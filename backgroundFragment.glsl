#version 330 core

in vec2 uv;

out vec4 FragColor;

float random(vec2 probablyPosition){
   return fract(sin(dot(probablyPosition.xy, vec2(42.954387, 34.4583)))*8493.3285);
}

void main()
{
    if(uv.y > 0){
        FragColor = vec4(vec3(.2f, .8f, 1.0f) * (uv.y * 0.5f + 0.5f), 1.0f);
    }
    else{
        // float pixelSize = 0.5;
        // float noise = random((floor(uv.xy / pixelSize)*pixelSize));
        // vec3 baseColor = vec3(0.4, 0.4, 0.4); 
        // float noiseStrength = 0.2;

        // vec3 finalColor = baseColor + ((noise - 0.5)*noiseStrength);

        // FragColor = vec4(finalColor, 1.0f);
        FragColor = vec4(vec3(0.4, 0.4, 0.4), 1.0f);
    }
}