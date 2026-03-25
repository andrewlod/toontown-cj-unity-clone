Shader "Custom/Blur"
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


			void surf(Input IN, inout SurfaceOutput o)
			{
				
				float filter[9] = {
					0.0625,    0.125,    0.0625,
					0.125,    0.25,    0.125,
					0.0625,    0.125,    0.0625
				};
				float4 c = float4(0, 0, 0, 0);

				for (int i = -1; i < 2; i++) {
					for (int j = -1; j < 2; j++) {
						int coord = (i + 1) * 3 + (j + 1);
						c.rgb += filter[coord] * tex2D(_MainTex, IN.uv_MainTex + float2(j, i)).rgb;
					}
				}

				o.Albedo = c.rgb;
				o.Alpha = c.a;
			}

			ENDCG
	}
		FallBack "Diffuse"
}
