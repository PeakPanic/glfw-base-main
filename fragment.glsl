#version 330 core

in vec3 pos;
in vec2 uv;
in vec3 normal;

out vec4 FragColor;

uniform sampler2D texture0;

float random(vec2 probablyPosition){
   return fract(sin(dot(probablyPosition.xy, vec2(122.954387, 344.4583)))*83457493.3285);
}

void main()
{
   float pixelSize = 0.1;
   float noise = random((floor(pos.xy / pixelSize)*pixelSize));
   vec3 baseColor = vec3(0.35, 0.35, 0.75); 
   float noiseStrength = 0.3;

   vec3 finalColor = baseColor + ((noise - 0.5)*noiseStrength);

   FragColor = vec4(finalColor, 1.0f);
   //FragColor = vec4(0.2f, 0.2f, 0.6f, 1.0f);
   // FragColor = texture(texture0, uv);

   // if(FragColor.w <= 0.5){
   //    discard;
   // }
}  