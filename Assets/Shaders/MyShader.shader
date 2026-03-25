Shader "Custom/MyShader"
{
	Properties
	{
		_H("Hue",Range(0,360)) = 0.0
		_S("Saturation",Range(0,1)) = 0.0
		_V("Value",Range(0,1)) = 0.0
	}
		SubShader
	{
		Pass{
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag

			float _H, _S, _V;

			struct VertexOutput {
				float4 pos : SV_POSITION;
				float4 color : TEXCOORD0;
			};

			VertexOutput vert(float4 vertex:POSITION){
				VertexOutput vout;

				float C = _S * _V;
				float X = C * (1 - abs((_H / 60) % 2 - 1));
				float m = _V - C;
				float r, g, b;
				float H = _H;
				if (H < 60) {
					r = C;
					g = X;
					b = 0;
				}
				else if (H < 120) {
					r = X;
					g = C;
					b = 0;
				}
				else if (H < 180) {
					r = 0;
					g = C;
					b = X;
				}
				else if (H < 240) {
					r = 0;
					g = X;
					b = C;
				}
				else if (H < 300) {
					r = X;
					g = 0;
					b = C;
				}
				else {
					r = C;
					g = 0;
					b = X;
				}

				vout.color = float4(r + m, g + m, b + m, 1.0);
				vout.pos = UnityObjectToClipPos(vertex);
				return vout;
			}

			float4 frag(VertexOutput input) : COLOR{

				return input.color;
			}

			ENDCG
		}
    }
    FallBack "Diffuse"
}
