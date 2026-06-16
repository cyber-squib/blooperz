pico-8 cartridge // http://www.pico-8.com
version 43
__lua__
-- game --

game={
-- test

  frame=0;

  objects={};

  lbtn={{},{},{},{},{},{}};


  create=function(s,c)

    if(not c.update)return

    local o=setmetatable({},c)

    return add(s.objects,o)

  end;
  

  destroy=function(s,o)

    return del(s.objects,o)

  end;


  update=function(s,c)

    cls(c)

    for i=#s.objects,1,-1 do

      local o=s.objects[i]

      if(o)o:update()

    end

    s.frame+=1

    add(s.lbtn[0+1],btn(0),1)

    add(s.lbtn[1+1],btn(1),1)

    add(s.lbtn[2+1],btn(2),1)

    add(s.lbtn[3+1],btn(3),1)

    add(s.lbtn[4+1],btn(4),1)

    add(s.lbtn[5+1],btn(5),1)

    local i=s.lbtn[0+1]

    i={i[1],i[2],i[3],i[4],
       i[5],i[6],i[7],i[8]}

    local i=s.lbtn[1+1]

    i={i[1],i[2],i[3],i[4],
       i[5],i[6],i[7],i[8]}

    local i=s.lbtn[2+1]

    i={i[1],i[2],i[3],i[4],
       i[5],i[6],i[7],i[8]}

    local i=s.lbtn[3+1]

    i={i[1],i[2],i[3],i[4],
       i[5],i[6],i[7],i[8]}

    local i=s.lbtn[4+1]

    i={i[1],i[2],i[3],i[4],
       i[5],i[6],i[7],i[8]}

    local i=s.lbtn[5+1]

    i={i[1],i[2],i[3],i[4],
       i[5],i[6],i[7],i[8]}

  end;
  

  pbtn=function(n,h)

    local t,f=true,false

    local s=_game

    if(not h)h=5

    return s.lbtn[n+1][h]

  end;
  

}game.__index=game
-->8
-- baller --

baller={

  x=64;

  y=96;

  xs=0;

  ys=0;

  launch=false;

  blockers={};

  jump=0;

  init=function(s,o)

    palt(0,false)

    palt(11,true)

    s.blockers=o

  end;

  debug=function(s)
  
    circ(s.x,s.y,8,4)

  end;

  update=function(s)

    --s:debug()

    s:step()

    s:draw()

  end;

  flinch=function(s)

    for i=#s.blockers,1,-1 do

      local o=s.blockers[i]

      o:block(s)

    end

  end;

  step=function(s)

    --local pbtn=_game.pbtn

    local obtn=btn

    local btn=_game.pbtn -- fuuuuuuudge

    --assert(btn)

    if(s.jump>0)s.jump-=.015

    local t,f=true,false

    if s.launch then

      s.x+=s.xs*4

      _progress:increment(
       -s.ys*.001)

      --if(s.ys<0 and s.y<=96)then
      if not s.bounce then
        for i=#s.blockers,1,-1
         do

          local o=s.blockers[i]

          o.y-=s.ys*4

        end

      else

        s.y+=s.ys*4

        if(s.y<96)s.y=96

        if(s.y+sin(s.jump)*32
         >132)then

          run()

          _game:destroy(s)

        end

      end

      s:flinch()

      local d=.99

      s.xs*=d

      s.ys*=d

      local b=.9

      --if(obtn(5))b=.7

      if(s.jump<=0)then

        --[[if(not btn(5))]]s.xs*=b

        --[[if(not btn(5))]]s.ys*=b

      end

      --if(--[[s.jump<.01 and]] btnp(4))s.jump=.5

      if(btnp(4))s.jump=.5
      if(btnp(4))sfx(1)

      --if(btnp(5))s.jump=.01

      --if(s.jump==-.5 and not obtn(4))s.jump=.5

      if(abs(s.xs)<.1)s.xs=0

      if(abs(s.ys)<.1)s.ys=0

      if(s.xs==0and s.ys==0)then

        s.launch=f

      end

      if(s.x<8)s.xs=abs(s.xs)

      if(s.x>120)s.xs=-abs(s.xs)

    elseif(btn(0)and btn(2))then

      s.xs=-1 s.ys=-1

    elseif(btn(2)and btn(1))then

      s.xs=1  s.ys=-1

    --elseif(btn(1)and btn(3))then

      --s.xs=1  s.ys=1

    --elseif(btn(3)and btn(0))then

      --s.xs=-1 s.ys=1

    elseif(btn(0))then

      s.xs=-1

      s.ys=0

    elseif(btn(1))then

      s.xs=1

      s.ys=0

    elseif(btn(2))then

      s.xs=0

      s.ys=-1

    elseif(btn(3))then

      s.xs=0

      s.ys=1

    end

    if not s.launch and

    not obtn(0) and not obtn(1)

    and not obtn(2) and 

    not obtn(3) then

      if(s.xs!=0

       or s.ys!=0)then
       
        -- impact modifiers -- 

        local g=-1

        if(s.ys>-1)g=1

        s.launch=t

        s.ys-=.5

        s.ys*=.9

        s.xs*=(1-abs(s.ys))*g

        s.xs*=1.5

        s.jump=.5
        
        sfx(1)
        
        if(s.ys>0)s.bounce=true

      else

        s.launch=f

      end

    end

  end;

  draw=function(s)

    local t,f=true,false

    local n=0

    -- draw baller shadow --
    

    if(s.jump>0)then

      spr(n+32,s.x-8,s.y)

      spr(n+32,s.x,s.y,1,1,t)

    end

    -- draw baller rolling --
    
    local j=sin(s.jump)*32

    local s={
      y=s.y,
      x=s.x,
      ys=s.ys,
      xs=s.xs,
      launch=s.launch,
      jump=s.jump
    }

    s.y+=j

    if((s.xs!=0 or s.ys!=0))then
    --if(s.jump>0)then
    
      local r=
       flr((time()*12)%4)

      if(s.jump<.01 and
       s.launch)then
       
        r=0
        --return
        
      end

      if s.jump<.01 then

      elseif r==0 then

        local n=n+10

        spr(n,s.x-8,s.y-8,1,2)

        spr(n,s.x,s.y-8,1,2,t)

      elseif r==1 then

        local n=n+11

        spr(n,s.x-8,s.y-8,1,2)

        spr(n,s.x,s.y-8,1,2,t)

      elseif r==2 then

        local n=n+10

        spr(n,s.x-8,s.y-8,1,2)

        spr(n,s.x,s.y-8,1,2,t)

      elseif r==3 then

        local n=n+12

        spr(n,s.x,s.y-8,1,2)

        spr(n,s.x-8,s.y-8,1,2,t)

      end

      local a=16

      -- draw baller point --        

      if s.launch then

      elseif(s.xs==-1and s.ys==-1)then

        a*=.75

        local n=n+6

        local x=s.x+s.xs*a-8

        local y=s.y+s.ys*a-8

        local r=
         flr((time()*2)%2)==0

        if(r)n+=32

        spr(n,x,y,2,2)

      elseif(s.xs==1and s.ys==-1)then

        a*=.75

        local n=n+6

        local x=s.x+s.xs*a-8

        local y=s.y+s.ys*a-8

        local r=
         flr((time()*2)%2)==0

        if(r)n+=32

        spr(n,x,y,2,2,t)

      elseif(s.xs==1and s.ys==1)then

        a*=.75

        local n=n+8

        local x=s.x+s.xs*a-8

        local y=s.y+s.ys*a-8

        local r=
         flr((time()*2)%2)==0

        if(r)n+=32

        spr(n,x,y,2,2)

      elseif(s.xs==-1and s.ys==1)then

        a*=.75

        local n=n+8

        local x=s.x+s.xs*a-8

        local y=s.y+s.ys*a-8

        local r=
         flr((time()*2)%2)==0

        if(r)n+=32

        spr(n,x,y,2,2,t)

      elseif(s.xs==-1 and s.ys==0)then

        local n=n+4

        local x=s.x+s.xs*a-8

        local y=s.y+s.ys*a-8

        local r=
         flr((time()*2)%2)==0

        if(r)n+=32

        spr(n,x,y,2,2,t)

      elseif(s.xs==1 and s.ys==0)then

        local n=n+4

        local x=s.x+s.xs*a-8

        local y=s.y+s.ys*a-8

        local r=
         flr((time()*2)%2)==0

        if(r)n+=32

        spr(n,x,y,2,2)

      elseif(s.xs==0 and s.ys==-1)then

        local n=n+2

        local x=s.x+s.xs*a-8

        local y=s.y+s.ys*a-8

        local r=
         flr((time()*2)%2)==0

        if(r)n+=32

        spr(n,x,y,1,2)

        spr(n,x+8,y,1,2,t)

      elseif(s.xs==0 and s.ys==1)then

        local n=n+3

        local x=s.x+s.xs*a-8

        local y=s.y+s.ys*a-8

        local r=
         flr((time()*2)%2)==0

        if(r)n+=32

        spr(n,x+8,y,1,2)

        spr(n,x,y,1,2,t)

      end
      

    -- draw baller idle --
      

    --else
    end if s.jump<.01 or
     (s.xs==0 and s.ys==0) then

      local r=

       flr((time()*2)%2)==0

      if(r) then

        spr(n,s.x-8,s.y-8,1,2)

        spr(n,s.x,s.y-8,1,2,t)

      else

        n+=1

        spr(n,s.x,s.y-8,1,2)

        spr(n,s.x-8,s.y-8,1,2,t)

      end

    end

  end;

}baller.__index=baller

-->8
-- blocker --

blocker={

  x=flr(rnd(96))+16;

  y=16;

  init=function(s,y)

    s.y=y;

    return s

  end;

  debug=function(s)

    circ(s.x,s.y,8,4)

  end;

  update=function(s)

    s:draw()

    s:step()

  end;

  step=function(s)

    if(s.y>144)then

      s.y-=144

      s.x=flr(rnd(96))+16

    end

  end;

  draw=function(s)

    local n=64

    local t,f=true,false

    spr(n,s.x-12,s.y-4,1,1)

    spr(n+1,s.x-4,s.y-4,1,1)

    spr(n,s.x+4,s.y-4,1,1,t)

  end;

  block=function(s,o)

    local w,h=16,4

    if

      o.jump<.1

    and

      abs(s.x-o.x)<w

    and

      abs(s.y-o.y)<h

    then

      o.ys*=-1

      s.y-=o.ys/abs(o.ys)*6

      o.ys*=.9

    end

  end;

}blocker.__index=blocker
-->8
-- progress --

progress={

  status=0;

  time=1;

  increment=function(s,n)

    s.status+=n

    if(s.status>100)then

      s.status=100

      run()

    end

  end;

  pass=function(s,n)

    s.time-=n

    if(s.time<0)then

      s.time=0

      run()

    end

  end;

  init=function(s)

    pal(10,-6,1)

    pal(9,-4,1)

    _progress=s

    return s

  end;

  update=function(s)

    s:draw()

    s:step()

  end;

  draw=function(s)

    map(0,0,0,
     (s.status*100*40)%16-16)

    local x1,y1,x2,y2

    local x,y,w,h

    x=0

    y=0

    w=8

    h=128

    x1=x

    y1=y

    x2=x+w-1

    y2=y+h-1

    rectfill(x1,y1,x2,y2,15)

    x=3

    y=2

    w=2

    h=124

    x1=x

    y1=y

    x2=x+w-1

    y2=y+h-1

    rectfill(x1,y1,x2,y2,1)

    x=2

    y=2+120-120*s.status

    w=4

    h=4

    x1=x

    y1=y

    x2=x+w-1

    y2=y+h-1

    rectfill(x2,y2,x1,y1,12)

    x=120

    y=0

    w=8

    h=128

    x1=x

    y1=y

    x2=x+w-1

    y2=y+h-1

    rectfill(x1,y1,x2,y2,15)

    x=123

    y=125

    w=2

    h=122*s.time

    x1=x

    y1=y

    x2=x+w-1

    y2=y-h-1

    rectfill(x1,y1,x2,y2,2)

    x1=7

    y1=0

    x2=x1

    y2=128

    line(x1,y1,x1,y2,0)

    x1=120

    line(x1,y1,x1,y2,0)
    

  end;

  step=function(s)

    s:pass(.0005)

  end;

}progress.__index=progress

-->8
-- setup --

function _init()

  _game=setmetatable({},game)

  _game:create(baller):init({

    _game:create(blocker)
     :init(-16);

    _game:create(blocker)
     :init(56);

  })

  _game:create(progress):init()

  _game:create(checkpoint)
   :init()

end

function _update60()

  _game:update(11)

end
-->8
-- checkpoint --

checkpoint={

   x=64;
   
   y=64;
   
  init=function(s)
  
    return s
    
  end;

  update=function(s)

    s:draw()

    s:step()

  end;
  
  draw=function(s)
  
    circ(s.x,s.y,8,8)
  
  end;
  
  step=function(s)
  
  end;

}checkpoint.__index=checkpoint
__gfx__
bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb00bbbbbbbb000000000000000000000000
bbbbbbbbb000bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb00bbbbb0ccbbbbbbbb000000000000000000000000
bbb0000b0ccc0bbbbbbbbbb7777bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb77bbbbbbbbbbbbbb00ccbbbb0ccc000bbbbb000000000000000000000000
bb0cccc0c99c0bbbbbbbbb78887bbbbbbbbbbbb777bbbbbbbbb777777777bbbbbbb7887bbbbbbbbbbbb0ccccbbb0ccc6c1c00bbb000000000000000000000000
bb0c99cccc9c0bbbbbbbb788887bbbbbbbbbbbb7887bbbbbbbb788888887bbbbbb788887bbb77bbbbb0cccccbbb0ccc6c1ccc0bb000000000000000000000000
bb0c9cccccccc0bbbbbb7888887bbbbbbb7777778887bbbbbbb788888873bbbbbb7888887b787bbbbb0ccc16bb0cccccccc6cc0b000000000000000000000000
b0ccccccc0ccc0bbbbb78888887bbbbbbb78888888887bbbbbb78888873bbbbbbb7e888887887bbbb0cccc16bb0ccccc6cc6ccc0000000000000000000000000
b0ccccccc0ccc0bbbbb7888888777bbbbb788888888887bbbbb78888887bbbbbbb37e88888887bbbb0cccc1cbb0ccccc6cc6ccc0000000000000000000000000
b0cccc0cccc6c0bbbbb7ee8888887bbbbb788888888887bbbbb788888887bbbbbbb37e8888887bbbb0cccc1cbb0cccccccccccc0000000000000000000000000
b0cc6c0c0c6cc0bbbbb7778888887bbbbb7888888888e7bbbbb788e888887bbbbbbb37e888887bbbb0cc6c1cbb0cccccccccccc0000000000000000000000000
bb0cc6ccccc690bbbbb33788888e7bbbbb7eeeee888e73bbbbb78e7e888887bbbbbbb78888887bbbbb0c6c1cbb09ccccccccc90b000000000000000000000000
bb096cc0cccc03bbbbbbb78888e73bbbbb77777788e73bbbbbb7e737e88887bbbbbb788888887bbbbb096cccbbb0cc1cccc990bb000000000000000000000000
bbb099ccccc90bbbbbbbb7888e73bbbbbb333337ee73bbbbbbb773b37e88e7bbbbbb7eeeeeee7bbbbbb099ccbbb09c1c99900bbb000000000000000000000000
bbb3009999903bbbbbbbb7eee73bbbbbbbbbbbb7773bbbbbbbbbbbbb37ee73bbbbbb777777777bbbbbbb0099bbbb0909000bbbbb000000000000000000000000
bbbb33000003bbbbbbbbb77773bbbbbbbbbbbbb333bbbbbbbbbbbbbbb3773bbbbbbb333333333bbbbbbbbb00bbbbb000bbbbbbbb000000000000000000000000
bbbbbb33333bbbbbbbbbb3333bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb33bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb000000000000000000000000
bbbbb333aaaaaaaabbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb00bbbbbbbb00000000000000000000000000000000
bbb33333aaaaaaaabbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb00cc00bbbbbb00000000000000000000000000000000
bb333333aabbbbaabbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb0cccccc00bbbb00000000000000000000000000000000
bb333333aabbbbaabbbbbbbffffbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbffbbbbbbbbbbbb0ccccccccc0bbb00000000000000000000000000000000
bb333333aabbbbaabbbbbbf888fbbbbbbbbbbbbbbbbbbbbbbbbfffffffffbbbbbbbf88fbbbbbbbbbb0ccccccccccc0bb00000000000000000000000000000000
bb333333aabbbbaabbbbbf8888fbbbbbbbbbbbbfffbbbbbbbbbf8888888fbbbbbbf8888fbbbffbbbb0ccc0cccccccc0b00000000000000000000000000000000
bbb33333aaaaaaaabbbbf88888fbbbbbbbbbbbbf88fbbbbbbbbf888888fbbbbbbbf88888fbf8fbbbb0ccc0cccc0ccc0b00000000000000000000000000000000
bbbbb333aaaaaaaabbbf888888fbbbbbbbffffff888fbbbbbbbf88888fbbbbbbbbfe88888f88fbbbb0cccccccc0ccc0b00000000000000000000000000000000
00000000bbbbbbbbbbbf888888fffbbbbbf888888888fbbbbbbf888888fbbbbbbbbfe8888888fbbbb0cc6ccccccccc0b00000000000000000000000000000000
00000000bbbbbbbbbbbfee888888fbbbbbf8888888888fbbbbbf8888888fbbbbbbbbfe888888fbbbb09cccccccc6cc0b00000000000000000000000000000000
00000000bbaaaabbbbbfff888888fbbbbbf8888888888fbbbbbf88e88888fbbbbbbbbfe88888fbbbbb09ccc0ccccc90b00000000000000000000000000000000
00000000bbaaaabbbbbbbf88888efbbbbbf888888888efbbbbbf8efe88888fbbbbbbbf888888fbbbbb000ccc0ccc000b00000000000000000000000000000000
00000000bbaaaabbbbbbbf8888efbbbbbbfeeeee888efbbbbbbfefbfe8888fbbbbbbf8888888fbbbbb0ee099cc90ee0b00000000000000000000000000000000
00000000bbaaaabbbbbbbf888efbbbbbbbffffff88efbbbbbbbffbbbfe88efbbbbbbfeeeeeeefbbbb0eeee00990eeee000000000000000000000000000000000
00000000bbbbbbbbbbbbbfeeefbbbbbbbbbbbbbfeefbbbbbbbbbbbbbbfeefbbbbbbbfffffffffbbbb08888030008888000000000000000000000000000000000
00000000bbbbbbbbbbbbbffffbbbbbbbbbbbbbbfffbbbbbbbbbbbbbbbbffbbbbbbbbbbbbbbbbbbbbb000000b3300000000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
06666666666666660000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
06666666666666660000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0ddddddddddddddd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0ddddddddddddddd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
0ddddddddddddddd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
33333333333333330000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
__label__
fffffff0bbqqqqbbqqbbbbqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqbbqqbbbbqq0fffffff
fffffff0bbbbbbbbqqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqq0fffffff
fff11ff0bbbbbbbbqqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqq0fffffff
fff11ff0qqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqqbbbbbbbb0fffffff
fff11ff0qqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqqbbbbbbbb0fffffff
fff11ff0qqbbbbqqbbqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqbbbbqqbbqqqqbb0fffffff
fff11ff0qqbbbbqqbbqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqbbbbqqbbqqqqbb0fffffff
fff11ff0qqbbbbqqbbqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqbbbbqqbbqqqqbb0fffffff
fff11ff0qqbbbbqqbbqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqbbbbqqbbqqqqbb0fffffff
fff11ff0qqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqqbbbbbbbb0ff22fff
fff11ff0qqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqqbbbbbbbb0ff22fff
fff11ff0bbbbbbbbqqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqq0ff22fff
fff11ff0bbbbbbbbqqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqq0ff22fff
fff11ff0bbqqqqbbqqbbbbqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqbbqqbbbbqq0ff22fff
fff11ff0bbqqqqbbqqbbbbqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqbbqqbbbbqq0ff22fff
fff11ff0bbqqqqbbqqbbbbqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqbbqqbbbbqq0ff22fff
fff11ff0bbqqqqbbqqbbbbqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqbbqqbbbbqq0ff22fff
fff11ff0bbbbbbbbqqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqq0ff22fff
fff11ff0bbbbbbbbqqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqq0ff22fff
fff11ff0qqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqqbbbbbbbb0ff22fff
fff11ff0qqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqqbbbbbbbb0ff22fff
fff11ff0qqbbbbqqbbqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqbbbbqqbbqqqqbb0ff22fff
fff11ff0qqbbbbqqbbqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqbbbbqqbbqqqqbb0ff22fff
fff11ff0qqbbbbqqbbqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqbbbbqqbbqqqqbb0ff22fff
fff11ff0qqbbbbqqbbqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqbbbbqqbbqqqqbb0ff22fff
fff11ff0qqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqqbbbbbbbb0ff22fff
fff11ff0qqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqqbbbbbbbb0ff22fff
fff11ff0bbbbbbbbqqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqq0ff22fff
fff11ff0bbbbbbbbqqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqq0ff22fff
fff11ff0bbqqqqbbqqbbbbqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqbbqqbbbbqq0ff22fff
fff11ff0bbqqqqbbqqbbbbqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqbbqqbbbbqq0ff22fff
fff11ff0bbqqqqbbqqbbbbqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqbbqqbbbbqq0ff22fff
fff11ff0bbqqqqbbqqbbbbqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqbbqqbbbbqq0ff22fff
fff11ff0bbbbbbbbqqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqq0ff22fff
fff11ff0bbbbbbbbqqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqq0ff22fff
fff11ff0qqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqqbbbbbbbb0ff22fff
fff11ff0qqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqqbbbbbbbb0ff22fff
fff11ff0qqbbbbqqbbqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqbbbbqqbbqqqqbb0ff22fff
fff11ff0qqbbbbqqbbqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqbbbbqqbbqqqqbb0ff22fff
fff11ff0qqbbbbqqbbqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqbbbbqqbbqqqqbb0ff22fff
fff11ff0qqbbbbqqbbqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqbbbbqqbbqqqqbb0ff22fff
fff11ff0qqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqqbbbbbbbb0ff22fff
fff11ff0qqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqqbbbbbbbb0ff22fff
fff11ff0bbbbbbbbqqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqq0ff22fff
fff11ff0bbbbbbbbqqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqq0ff22fff
fff11ff0bbqqqqbbqqbbbbqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqbbqqbbbbqq0ff22fff
fff11ff0bbqqqqbbqqbbbbqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqbbqqbbbbqq0ff22fff
fff11ff0bbqqqqbbqqbbbbqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqbbqqbbbbqq0ff22fff
fff11ff0bbqqqqbbqqbbbbqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqbbqqbbbbqq0ff22fff
fff11ff0bbbbbbbbqqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqq0ff22fff
fff11ff0bbbbbbbbqqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqq0ff22fff
fff11ff0qqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqqbbbbbbbb0ff22fff
fff11ff0qqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqqbbbbbbbb0ff22fff
fff11ff0qqbbbbqqbbqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqbbbbqqbbqqqqbb0ff22fff
fff11ff0qqbbbbqqbbqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqbbbbqqbbqqqqbb0ff22fff
fff11ff0qqbbbbqqbbqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqbbbbqqbbqqqqbb0ff22fff
fff11ff0qqbbbbqqbbqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqbbbbqqbbqqqqbb0ff22fff
fff11ff0qqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqqbbbbbbbb0ff22fff
fff11ff0qqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb000000bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqqbbbbbbbb0ff22fff
fff11ff0bbbbbbbbqqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb00c1cc1c00bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqq0ff22fff
fff11ff0bbbbbbbbqqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb0ccc1cc1ccc0bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqq0ff22fff
fff11ff0bbqqqqbbqqbbbbqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb0cc6cccccc6cc0bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqbbqqbbbbqq0ff22fff
fff11ff0bbqqqqbbqqbbbbqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb0ccc6cc66cc6ccc0bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqbbqqbbbbqq0ff22fff
fff11ff0bbqqqqbbqqbbbbqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb0ccc6cc66cc6ccc0bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqbbqqbbbbqq0ff22fff
fff11ff0bbqqqqbbqqbbbbqqbbbbbbbbbbbbbbbbbbbbbbbbb00000000cccccccccccccc00bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqbbqqbbbbqq0ff22fff
fff11ff0bbbbbbbbqqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbb06666660cccccccccccccc00bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqq0ff22fff
fff11ff0bbbbbbbbqqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbb066666660sccccccccccs060bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqq0ff22fff
fff11ff0qqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb0dddddddd0ssccccccss0dd0bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqqbbbbbbbb0ff22fff
fff11ff0qqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb0dddddddd300ssssss003dd0bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqqbbbbbbbb0ff22fff
fff11ff0qqbbbbqqbbqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbb0ddddddddd3300000033ddd0bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqbbbbqqbbqqqqbb0ff22fff
fff11ff0qqbbbbqqbbqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbb000000000000333333000000bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqbbbbqqbbqqqqbb0ff22fff
fff11ff0qqbbbbqqbbqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbb333333333333333333333333bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqbbbbqqbbqqqqbb0ff22fff
fff11ff0qqbbbbqqbbqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqbbbbqqbbqqqqbb0ff22fff
fff11ff0qqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqqbbbbbbbb0ff22fff
fff11ff0qqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqqbbbbbbbb0ff22fff
fff11ff0bbbbbbbbqqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqq0ff22fff
fff11ff0bbbbbbbbqqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqq0ff22fff
fff11ff0bbqqqqbbqqbbbbqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqbbqqbbbbqq0ff22fff
fff11ff0bbqqqqbbqqbbbbqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqbbqqbbbbqq0ff22fff
fff11ff0bbqqqqbbqqbbbbqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqbbqqbbbbqq0ff22fff
fff11ff0bbqqqqbbqqbbbbqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqbbqqbbbbqq0ff22fff
fff11ff0bbbbbbbbqqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqq0ff22fff
fff11ff0bbbbbbbbqqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqq0ff22fff
fff11ff0qqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqqbbbbbbbb0ff22fff
fff11ff0qqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqqbbbbbbbb0ff22fff
fff11ff0qqbbbbqqbbqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqbbbbqqbbqqqqbb0ff22fff
fff11ff0qqbbbbqqbbqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqbbbbqqbbqqqqbb0ff22fff
fff11ff0qqbbbbqqbbqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqbbbbqqbbqqqqbb0ff22fff
fff11ff0qqbbbbqqbbqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqbbbbqqbbqqqqbb0ff22fff
fff11ff0qqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqqbbbbbbbb0ff22fff
fff11ff0qqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqqbbbbbbbb0ff22fff
fff11ff0bbbbbbbbqqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqq0ff22fff
fff11ff0bbbbbbbbqqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqq0ff22fff
fff11ff0bbqqqqbbqqbbbbqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqbbqqbbbbqq0ff22fff
fff11ff0bbqqqqbbqqbbbbqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqbbqqbbbbqq0ff22fff
fff11ff0bbqqqqbbqqbbbbqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqbbqqbbbbqq0ff22fff
fff11ff0bbqqqqbbqqbbbbqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb333333bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqbbqqbbbbqq0ff22fff
fff11ff0bbbbbbbbqqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb3333333333bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqq0ff22fff
fff11ff0bbbbbbbbqqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb333333333333bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqq0ff22fff
fff11ff0qqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb333333333333bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqqbbbbbbbb0ff22fff
fff11ff0qqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb333333333333bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqqbbbbbbbb0ff22fff
fff11ff0qqbbbbqqbbqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb333333333333bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqbbbbqqbbqqqqbb0ff22fff
fff11ff0qqbbbbqqbbqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb3333333333bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqbbbbqqbbqqqqbb0ff22fff
fff11ff0qqbbbbqqbbqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb333333bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqbbbbqqbbqqqqbb0ff22fff
fff11ff0qqbbbbqqbbqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqbbbbqqbbqqqqbb0ff22fff
fff11ff0qqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqqbbbbbbbb0ff22fff
fff11ff0qqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqqbbbbbbbb0ff22fff
fff11ff0bbbbbbbbqqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqq0ff22fff
fff11ff0bbbbbbbbqqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqq0ff22fff
fff11ff0bbqqqqbbqqbbbbqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqbbqqbbbbqq0ff22fff
fff11ff0bbqqqqbbqqbbbbqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqbbqqbbbbqq0ff22fff
fff11ff0bbqqqqbbqqbbbbqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqbbqqbbbbqq0ff22fff
fff11ff0bbqqqqbbqqbbbbqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqbbqqbbbbqq0ff22fff
fff11ff0bbbbbbbbqqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqq0ff22fff
fff11ff0bbbbbbbbqqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqq0ff22fff
fff11ff0qqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqqbbbbbbbb0ff22fff
fff11ff0qqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqqbbbbbbbb0ff22fff
fff11ff0qqbbbbqqbbqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqbbbbqqbbqqqqbb0ff22fff
fff11ff0qqbbbbqqbbqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqbbbbqqbbqqqqbb0ff22fff
ffccccf0qqbbbbqqbbqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqbbbbqqbbqqqqbb0ff22fff
ffccccf0qqbbbbqqbbqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqbbbbqqbbqqqqbb0ff22fff
ffccccf0qqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqqbbbbbbbb0ff22fff
ffccccf0qqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqqbbbbbbbb0ff22fff
fff11ff0bbbbbbbbqqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqq0ff22fff
fff11ff0bbbbbbbbqqqqqqqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqqqqq0ff22fff
fff11ff0bbqqqqbbqqbbbbqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqbbqqbbbbqq0ff22fff
fffffff0bbqqqqbbqqbbbbqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqbbqqbbbbqq0fffffff
fffffff0bbqqqqbbqqbbbbqqbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbqqqqbbqqbbbbqq0fffffff

__map__
3121310000000000000000000021312100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
2131210000000000000000000031213100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
3121310000000000000000000021312100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
2131210000000000000000000031213100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
3121310000000000000000000021312100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
2131210000000000000000000031213100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
3121310000000000000000000021312100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
2131210000000000000000000031213100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
3121310000000000000000000021312100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
2131210000000000000000000031213100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
3121310000000000000000000021312100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
2131210000000000000000000031213100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
3121310000000000000000000021312100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
2131210000000000000000000031213100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
3121310000000000000000000021312100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
2131210000000000000000000031213100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
3121310000000000000000000021312100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
2131210000000000000000000031213100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
3121310000000000000000000021312100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
2131210000000000000000000031213100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
__sfx__
010700000c5510d551005010050100501005010050100501005010050100501005010050100501005010050100501005010050100501005010050100501005010050100501005010000000000000000000000000
0103000002551045510555107551095510b5510c5510e551105411153113521155111750100500005000050000500005000050000500005000050000500005000050000500005000050000500005000050000500
