Shader "Custom/Sobel"
{
	Properties
	{
		_MainTex("Texture", 2D) = "white" {}
	}
		SubShader
	{
			CGPROGRAM
			#pragma surface surf Lambert

			uniform sampler2D _MainTex;

			struct Input {
				float2 uv_MainTex;
			};

			float3 rgbToGray(float3 rgb) {
				float color = (rgb.r  +rgb.g + rgb.b) / 3.0;
				return float3(color, color, color);
			}

			void surf(Input IN, inout SurfaceOutput o)
			{


				float filter[9] = {
					-1,    0,    1,
					-2,    0,    2,
					-1,    0,    1
				};
				float4 c = float4(0, 0, 0, 0);

				float filter2[9] = {
					-1,   -2,    -1,
					0,    0,    0,
					1,    2,    1
				};
				float4 d = float4(0, 0, 0, 0);

				for (int i = -1; i < 2; i++) {
					for (int j = -1; j < 2; j++) {
						int coord = (i + 1) * 3 + (j + 1);
						c.rgb += filter[coord] * rgbToGray(tex2D(_MainTex, IN.uv_MainTex + float2(j, i)).rgb);
						d.rgb += filter2[coord] * rgbToGray(tex2D(_MainTex, IN.uv_MainTex + float2(j, i)).rgb);
					}
				}


				float4 result = sqrt(pow(c, 2) + pow(d, 2));
				o.Albedo = result.rgb;
				o.Alpha = result.a;
			}

			ENDCG
	}
		FallBack "Diffuse"
}
