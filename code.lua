init = function()
  servo3=-360
    servo2=-0
      servo1=-360
      ox=70
     oy=-55
end

update = function()
  
  
  //servo limits
  if servo3<=-540 then servo3=-540 end
    if servo3>=-360 then servo3=-360 end
    
    
     if servo2>=servo3+270 then servo2=servo3+270 end
    if servo2<=servo3+90 then servo2=servo3+90 end
    
    
     if servo1>=servo2+0 then servo1=servo2+0 end
    if servo1<=servo2-180 then servo1=servo2-180 end

  //servo limits
  
  
  //preset states
  
  if keyboard.U then up=true end
  if keyboard.P then powerdown=true end
  if keyboard.I then spring=true end
  
   //preset states 
  
  
     //sprng
  if spring==true then
    
    if servo3<-500 then servo3down=true end 
    if servo3>-500 then servo3up=true end 
    
    if servo2<-550 then servo2down=true end 
    if servo2>-550 then servo2up=true end  
    
    if servo1<-780 then servo1=servo1+1 end 
    if servo1>-780 then servo1=servo1-1 end  
    
    if servo2==-550 and servo3==-500 and servo1==-780 then spring=false  end
    
    
    
    end
  //spring
  
  
  
  
  
  
  
  
   //up
  if up==true then
    
    if servo3<-450 then servo3down=true end 
    if servo3>-450 then servo3up=true end 
    
    if servo2<-630 then servo2down=true end 
    if servo2>-630 then servo2up=true end  
    
    if servo1<-720 then servo1=servo1+1 end 
    if servo1>-720 then servo1=servo1-1 end  
    
    if servo2==-630 and servo3==-450 and servo1==-720 then up=false  end
    
    
    
    end
  //up
  
  //powerdown
  if powerdown==true then
    
    if servo3<-500 then servo3down=true end 
    if servo3>-500 then servo3up=true end 
    
    if servo2<-560 then servo2down=true end 
    if servo2>-560 then servo2up=true end  
    
    if servo1<-600 then servo1=servo1+1 end 
    if servo1>-600 then servo1=servo1-1 end  
    
    
    if servo3==-500 and servo2==-560 and servo1==-600 then powerdown=false end
    end
  //powerdown
  
  // servo limits 
  if 1==2 then 
  if servo3>=-270 then servo3=-270 end
    if servo3<=-630 then servo3=-630 end
    
      if servo3>=-270 then servo3=-270 end
    if servo3<=-630 then servo3=-630 end
    end
  // servo limits
  
  
  
  
  
  if keyboard.E then servo3up=true end
    if keyboard.R then servo3down=true end
    
     if servo3up==true then  servo3=servo3-1 servo2=servo2-1 servo1=servo1-1  end
  if servo3down==true then  servo3=servo3+1 servo2=servo2+1 servo1=servo1+1  end
    
    servo3up=false
   servo3down=false 
    
     if servo3>0 then  s2y=cosd(servo3)*-50 end
     if servo3<0 then  s2y=cosd(servo3)*50 end
    
      if servo3>0 then  s2x=cosd(servo3+90)*50 end
      if servo3<0 then  s2x=cosd(servo3+90)*50 end
      
      
      
   
     if servo2>0 then  s1y=cosd(servo2)*-50 end
     if servo2<0 then  s1y=cosd(servo2)*50 end
    
      if servo2>0 then  s1x=cosd(servo2+90)*50 end
      if servo2<0 then  s1x=cosd(servo2+90)*50 end
      
      
      
r 
  
  
       if keyboard.LEFT then servo2up=true end
           if keyboard.RIGHT then servo2down=true end
             
  if servo2up==true then servo2=servo2-1 servo1=servo1-1  end
  if servo2down==true then servo2=servo2+1 servo1=servo1+1  end
    
  servo2down=false
  servo2up=false
  
  
  
    if keyboard.UP then servo1=servo1-1 end
           if keyboard.DOWN then servo1=servo1+1 end
           
           
    if keyboard.Q then handopen=handopen-0.1 end
           if keyboard.Z then  handopen=handopen+0.1 end
  if handopen>=8 then handopen=8 end
  if handopen<=3 then handopen=3 end
  
er



if save==true then 
 if save1==true then save1_servo3=servo3 save1_servo2=servo2 save1_servo1=servo1 save1_hand=handopen 
  save=false end



end
 

//save1
  if save1==true then
     
      
    if servo3<save1_servo3 then servo3down=true end 
    if servo3>save1_servo3 then servo3up=true end 
    
    if servo2<save1_servo2 then servo2down=true end 
    if servo2>save1_servo2  then servo2up=true end  
    
    if servo1<save1_servo1 then servo1=servo1+1 end 
    if servo1>save1_servo1 then servo1=servo1-1 end  
    
    if servo2==save1_servo2 and servo3==save1_servo3 and servo1==save1_servo1 then 
     if handopen<save1_hand then handopen=handopen+0.1 end 
    if handopen>save1_hand then  handopen=handopen-0.1 end 
   end
       if servo2==save1_servo2 and servo3==save1_servo3 and servo1==save1_servo1 and handopen==save1_hand then 
       save1=false end
     if handopen>7.8 then handopen=8 end
  end
  
    if -110 <=mouse.y and -110>=mouse.y-25 or -110>=mouse.y  and -110<=mouse.y+25 then 
  if 70<=mouse.x and 70>=mouse.x-25 or 70>=mouse.x and 70<=mouse.x+25  then  
 if mouse.press then  save1=true  end end end  
 //save1
 
 if save==true then 
 if save2==true then save2_servo3=servo3 save2_servo2=servo2 save2_servo1=servo1 save2_hand=handopen 
  save=false end end
 
//save2
if save2==true then

   
    if servo3<save2_servo3 then servo3down=true end 
    if servo3>save2_servo3 then servo3up=true end 
    
    if servo2<save2_servo2 then servo2down=true end 
    if servo2>save2_servo2  then servo2up=true end  

    if servo1<save2_servo1 then servo1=servo1+1 end 
    if servo1>save2_servo1 then servo1=servo1-1 end  
    
    if servo2==save2_servo2 and servo3==save2_servo3 and servo1==save2_servo1 then 
     if handopen<save2_hand then handopen=handopen+0.1 end 
    if handopen>save2_hand then  handopen=handopen-0.1 end 
   end
       if servo2==save2_servo2 and servo3==save2_servo3 and servo1==save2_servo1 and handopen==save2_hand then 
       save2=false 
     if handopen>7.8 then handopen=8 end

  end
  
    
 //save2
 

 
 
end
//save2

 if save==true then 
 if save3==true then save3_servo3=servo3 save3_servo2=servo2 save3_servo1=servo1 save3_hand=handopen 
  save=false end end

//save2
if save3==true then

    
    if servo3<save3_servo3 then servo3down=true end 
    if servo3>save3_servo3 then servo3up=true end 
    
    if servo2<save3_servo2 then servo2down=true end 
    if servo2>save3_servo2  then servo2up=true end  

    if servo1<save3_servo1 then servo1=servo1+1 end 
    if servo1>save3_servo1 then servo1=servo1-1 end  
    
    if servo2==save3_servo2 and servo3==save3_servo3 and servo1==save3_servo1 then 
     if handopen<save3_hand then handopen=handopen+0.1 end 
    if handopen>save3_hand then  handopen=handopen-0.1 end 
   end
       if servo2==save3_servo2 and servo3==save3_servo3 and servo1==save3_servo1 and handopen==save3_hand then 
       save3=false 
     if handopen>7.8 then handopen=8 end

  end
  
    
 //save2
 

 
 
end
//save2


 if -110 <=mouse.y and -110>=mouse.y-25 or -110>=mouse.y  and -110<=mouse.y+25 then 
  if -70<=mouse.x and -70>=mouse.x-25 or -70>=mouse.x and -70<=mouse.x+25  then  
 if mouse.press then  save3=true  end end end 
 
 
 if -110 <=mouse.y and -110>=mouse.y-25 or -110>=mouse.y  and -110<=mouse.y+25 then 
  if 0<=mouse.x and 0>=mouse.x-25 or 0>=mouse.x and 0<=mouse.x+25  then  
 if mouse.press then  save2=true  end end end 
 
  if 120 <=mouse.y and 120>=mouse.y-25 or 120>=mouse.y  and 120<=mouse.y+25 then 
  if -60<=mouse.x and -60>=mouse.x-25 or -60>=mouse.x and -60<=mouse.x+25  then  
 if mouse.press then  save=true  end end end  
 
 if handopen>7 and  handopen<7.5 then TG=false  end    
 if handopen>6 and handopen<7 then  TG=true  end 



// test object
    

// test object


end

draw = function()
       screen.drawSprite("sprite",0,50,800) 
      screen.setDrawRotation(servo1)
          screen.setDrawRotation(servo1-handopen)
          screen.drawSprite("handtop",s1y-s2y,-s1x+s2x-50,170)
           screen.setDrawRotation(servo1+handopen)
               screen.drawSprite("handbottom",s1y-s2y,-s1x+s2x-50,170)
            screen.setDrawRotation(servo1)        
     screen.drawSprite("servo",s1y-s2y,-s1x+s2x-50,40) 
     screen.drawSprite("bar",s1y-s2y,-s1x+s2x-50,100)

   
         screen.setDrawRotation(0)
               screen.setDrawRotation(servo2)
     screen.drawSprite("servo2",-s2y,s2x-50,40) 
          screen.drawSprite("bar2",-s2y,s2x-50,100)
              screen.setDrawRotation(0)
                     screen.drawSprite("servoholder",0,-50,40)
                  screen.setDrawRotation(servo3+90)
     screen.drawSprite("servo",0,-50,40)

               screen.drawSprite("bar",0,-50,100)
                   screen.setDrawRotation(0)
                     screen.drawSprite("save",70,-110,50)
                           screen.drawText("Save 1",70,-110,15, "rgba(200,240,100)") 
                           
                           
                               screen.drawSprite("save",0,-110,50)
                           screen.drawText("Save 2",0,-110,15, "rgba(200,40,100)") 
                           
                                screen.drawSprite("save",-70,-110,50)
                           screen.drawText("Save 3",-70,-110,15, "rgba(20,40,250)") 
                           
                           
                                screen.drawSprite("save",-60,120,70)
                           screen.drawText("Save",-60,120,25, "rgba(20,220,20)") 
                            screen.setDrawRotation(servo1)   
                           tox= s1y-s2y
                            toy= -s1x+s2x-50
              if TG==true then  screen.drawSprite("testobject2",tox,toy,185) end
                    screen.setDrawRotation(0)
                         if TG==true  then 
                           if servo1-servo2<-90 then  ox=tox+40 end     if servo1-servo2>-90 then  ox=tox-40  end 
                          
                         end
           if TG==false then  screen.drawSprite("testobject",ox,-55,25) end
                   print("servo3 "+servo3)
                      print("servo2" +servo2)
                         print("servo1"+servo1)
                         
                         
                         print(handopen)
