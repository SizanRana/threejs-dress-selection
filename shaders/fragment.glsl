varying vec2 vUv;

uniform float uTime;
uniform float uTimeline;
uniform int uStartIndex;
uniform int uEndIndex;
uniform sampler2D uImage1;
uniform sampler2D uImage2;
uniform sampler2D uImage3;
uniform sampler2D uImage4;

#define NUM_OCTAVES 5

float rand(vec2 n){
  return fract(sin(dot(n,vec2(12.9898,4.1414)))*43758.5453);
}

float noise(vec2 p){
  vec2 ip=floor(p);
  vec2 u=fract(p);
  u=u*u*(3.-2.*u);
  
  float res=mix(
    mix(rand(ip),rand(ip+vec2(1.,0.)),u.x),
    mix(rand(ip+vec2(0.,1.)),rand(ip+vec2(1.,1.)),u.x),u.y);
    return res*res;
  }
  
  float fbm(vec2 x){
    float v=0.;
    float a=.5;
    vec2 shift=vec2(100);
    // Rotate to reduce axial bias
    mat2 rot=mat2(cos(.5),sin(.5),-sin(.5),cos(.50));
    for(int i=0;i<NUM_OCTAVES;++i){
      v+=a*noise(x);
      x=rot*x*2.+shift;
      a*=.5;
    }
    return v;
  }
  
  vec4 sampleColor(int index,vec2 uv){
    if(index==0){
      return texture2D(uImage1,uv);
    }else if(index==1){
      return texture2D(uImage2,uv);
    }else if(index==2){
      return texture2D(uImage3,uv);
    }else if(index==3){
      return texture2D(uImage4,uv);
    }
    
    return vec4(1.);
  }
  
  void main(){
    vec2 uv=vUv;
    
    uv-=.5;
    
    float wave=fbm(3.5*uv+uTime/3.);
    float strength=smoothstep(.0,1.,uTimeline)-smoothstep(2.,3.,uTimeline);
    
    float distort=mix(1.,1.2+strength,wave);
    uv*=distort;
    uv+=.5;
    
    if(uv.x<0.||uv.x>1.||uv.y<0.||uv.y>1.){
      discard;
    }
    
    vec4 startTexture=sampleColor(uStartIndex,uv);
    vec4 endTexture=sampleColor(uEndIndex,uv);
    
    float changeTimeline=smoothstep(.5,2.,uTimeline);
    float mixer=1.-step(changeTimeline,wave);
    
    vec4 tex=mix(startTexture,endTexture,mixer);
    
    gl_FragColor=tex;
  }
  