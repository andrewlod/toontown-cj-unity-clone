Shader "Custom/BlackAndWhite"
{
	Properties
	{ 
		_MainTex("Texture", 2D) = "white" {}
	}
		SubShader
	{
		Pass{
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			uniform sampler2D _MainTex;

			struct VertexInput {
				float4 vertex : POSITION;
				float4 texCoord : TEXCOORD0;
			};

			struct VertexOutput {
				float4 pos : SV_POSITION;
				float4 texCoord : TEXCOORD0;
			};

			VertexOutput vert(VertexInput input) {
				VertexOutput vout;

				vout.pos = UnityObjectToClipPos(input.vertex);
				vout.texCoord = input.texCoord;
				return vout;
			}

			float4 frag(VertexOutput input) : COLOR{
				float4 color = tex2D(_MainTex, input.texCoord.xy);
				float mean = color.r * 0.3 + color.g * 0.59 + color.b + 0.11;
				return float4(mean, mean, mean, 0);
			}

			ENDCG
		}
	}
		FallBack "Diffuse"
}
