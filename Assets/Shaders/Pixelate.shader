Shader "Custom/Pixelate"
{
	Properties
	{
		_MainTex("Texture", 2D) = "white" {}
		size("Size", Range(0,64)) = 8
	}
		SubShader
	{
		Pass{
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#include "UnityCG.cginc"

			uniform sampler2D _MainTex;
			uniform float4 _MainTex_TexelSize;
			int size;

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
				float x = input.texCoord.x;
				float y = input.texCoord.y;

				float _size_x = _MainTex_TexelSize.z / (float)size;
				float _size_y = _MainTex_TexelSize.w / (float)size;


				float4 color = tex2D(_MainTex, float2(floor(x*_size_x)/_size_x, floor(y*_size_y)/_size_y));
				return color;
			}

			ENDCG
		}
	}
		FallBack "Diffuse"
}
