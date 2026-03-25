Shader "Custom/Toon"
{
	Properties
	{
		_MainTex("Texture", 2D) = "white" {}
		
		//Cor do objeto
		[HDR]
		_Color("Color", Color) = (0.4,0.4,0.4,1)

		//Cor do ambiente
		[HDR]
		_AmbientColor("Ambient Color", Color) = (0.4,0.4,0.4,1)

		//Cor especular (brilho/reflexo)
		[HDR]
		_SpecularColor("Specular Color", Color) = (0.9,0.9,0.9,1)
		_Glossiness("Glossiness", Float) = 32

		//Rim: iluminação nas bordas do objeto para simular a luz refletida
		[HDR]
		_RimColor("Rim Color", Color) = (1,1,1,1)
		_RimAmount("Rim Amount", Range(0, 1)) = 0.716
	}
		SubShader
		{
			Tags {
				"LightMode" = "ForwardBase"
				"PassFlags" = "OnlyDirectional"
			}

			Pass {
				CGPROGRAM
					#pragma vertex vert
					#pragma fragment frag
					#include "UnityCG.cginc"
					#include "Lighting.cginc"

					float4 _Color;
					float4 _AmbientColor;
					float _Glossiness;
					float4 _SpecularColor;
					float4 _RimColor;
					float _RimAmount;

					sampler2D _MainTex;

					
					struct VertexInput {
						float4 vertex : POSITION;	//Cálculo de vértices
						float3 normal : NORMAL;		//Cálculo de normais
						float4 texcoord : TEXCOORD0;//Textura
					};

					struct VertexOutput {
						float4 pos : SV_POSITION;	//Posição
						float3 worldNormal : NORMAL;//Normais para cálculos como iluminação e intensidade
						float4 texcoord : TEXCOORD0;//Textura
						float3 viewDir : TEXCOORD1;	//Para specular light e rim lighting
					};

					VertexOutput vert(VertexInput input) {
						VertexOutput output;
						output.pos = UnityObjectToClipPos(input.vertex);			//Cálculo de vértices
						output.worldNormal = UnityObjectToWorldNormal(input.normal); //Cálculo de normais
						output.texcoord = input.texcoord;
						output.viewDir = WorldSpaceViewDir(input.vertex); //Direção do vértice em relação à câmera

						return output;
					}

					fixed4 frag(VertexOutput i) : COLOR {
						//Intensidade de luz: ao invés de uma transição gradual de iluminação, ela é abrupta
						float3 normal = normalize(i.worldNormal);
						float NdotL = dot(_WorldSpaceLightPos0, normal);
						float lightIntensity = smoothstep(0, 0.01, NdotL);

						float4 light = lightIntensity * _LightColor0;

						//Intensidade de reflexão especular: produto entre a normal e o vetor entre a viewDir e a fonte de luz
						float3 viewDir = normalize(i.viewDir);
						float3 halfVector = normalize(_WorldSpaceLightPos0 + viewDir);
						float NdotH = dot(normal, halfVector);

						float specularIntensity = pow(NdotH * lightIntensity, _Glossiness * _Glossiness);
						float specularIntensitySmooth = smoothstep(0.005, 0.01, specularIntensity);
						float4 specular = specularIntensitySmooth * _SpecularColor;

						//Cálculo do rim: permite que o objeto se destaque em meio às superfícies planas. Superfícies que estão viradas para fora da câmera
						float4 rimDot = 1 - dot(viewDir, normal);
						float rimIntensity = smoothstep(_RimAmount - 0.01, _RimAmount + 0.01, rimDot);
						float4 rim = rimIntensity * _RimColor;

						//Carrega textura
						float4 texColor = tex2D(_MainTex, i.texcoord.xy);

						//Tudo junto
						return _Color * texColor * (_AmbientColor + light + specular + rim);
					}
				ENDCG
			}
		}
			FallBack "Diffuse"
}
