#version 330 core

in vec2 uv;

out vec4 FragColor;

uniform sampler2D texture0;

float random(vec2 probablyPosition){
   return fract(sin(dot(probablyPosition.xy, vec2(42.954387, 34.4583)))*8493.3285);
}

void main()
{
    if(uv.y > -0.75f){
        if(uv.y < -.5 && (uv.x > -0.125f && uv.x < 0.125f)){
            FragColor = textrue(texture0, (uv * -1 + vec2(0.5f, 0.5f- -0.625f))*2.0f)
        }
    }
    else{
        // float pixelSize = 0.5;
        // float noise = random((floor(uv.xy / pixelSize)*pixelSize));
        // vec3 baseColor = vec3(0.4, 0.4, 0.4); 
        // float noiseStrength = 0.2;

        // vec3 finalColor = baseColor + ((noise - 0.5)*noiseStrength);

        // FragColor = vec4(finalColor, 1.0f);
        FragColor = vec4(vec3(0.8f, 0.0f, 0.0f), 1.0f);
    }
}