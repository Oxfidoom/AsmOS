<!doctype html>
<body>
<pre>
  <a href="https://oxfidoom.github.io/AsmOS/page/progcode/progcode.html">KEMBALI</a>
</pre>
<pre>
  <code>

use OpenGL qw(:all);
use OpenGL::GLUT qw(:all);
use lib '.';
use model2;
use model3;

my $playerx1 = 0;
my $playerz1 = 0;

my $x1 = 0;
my $x2 = 5;

my $keyrota = 0;
my $keyrotb = 0;
my $keyrotc = 0;
my $keyrotaa = 0;
my $keyrotbb = 0;
my $keyrotbody = 0;

my $side = 0;

my $rotatex = 0;
my $rotatexbody = 0;
my $rotatexa = -20;
my $rotatexb = 20;
my $rotatexaa = 0;
my $rotatexbb = 20;
my $translatea = 0.6;

sub display
{
glClearColor(1,1,1,1);
glClear(GL_COLOR_BUFFER_BIT | GL_DEPTH_BUFFER_BIT);

glMatrixMode(GL_PROJECTION);
glLoadIdentity();
gluPerspective(50.0, 1.0, 3.0, 100.0);
glMatrixMode(GL_MODELVIEW);
glLoadIdentity();
gluLookAt($x1, 5, $x2,  
          $x1, 1, 0, 
          0, 2, 0.0); 
 
model3::dirt();
model3::farm();

glTranslatef($playerx1, 0,$playerz1);
glRotatef($rotatex,0,1,0);       
glPushMatrix();
glTranslatef(0, $translatea, 0);
model2::head();
model2::neck();
glRotatef($rotatexbody,0,1,0);
model2::body();

glPushMatrix();
glTranslatef(0, 0.7, 0);
glRotatef($rotatexa,1,0,0);
model2::handLa();
model2::handLb();
glPopMatrix();

glPushMatrix();
glTranslatef(0, 0.7, 0);
glRotatef($rotatexb,1,0,0);
model2::handRa();	
model2::handRb();
glPopMatrix();

glPopMatrix();


glPushMatrix();
glTranslatef(0, $translatea, 0);
glTranslatef(0,0, 0);
glRotatef($rotatexa,1,0,0);
model2::footRa();

glPushMatrix();
glTranslatef(0, -0.5, 0);
glRotatef($rotatexaa,1,0,0);
model2::footRb();
glPopMatrix();
glPopMatrix();

glPushMatrix();
glTranslatef(0, $translatea, 0);
glTranslatef(0, 0, 0);
glRotatef($rotatexb,1,0,0);
model2::footLa();

glPushMatrix();
glTranslatef(0, -0.5, 0);
glRotatef($rotatexaa,1,0,0);
model2::footLb();
glPopMatrix();

glPopMatrix();






glutSwapBuffers();
}
sub kb{
	my ($key) = @_;
	my $char = chr($key);
	if ($char eq 'c'){
		
	}
	if ($char eq 'x'){
		
	}
	if ($rotatex >= 361){
		$rotatex = 0;
	}
	if ($rotatex <= -1){
		$rotatex = 360;
	}
	if ($char eq 'a'){
		$rotatex = $rotatex - 45;
	}
	if ($char eq 'd'){
		$rotatex = $rotatex + 45;
	}
	
	if ($char eq 'w'){
		if ($rotatex >= 360){
		   $playerz1 = $playerz1 + 0.1;
	    }
		if ($rotatex == 0){
			$playerz1 = $playerz1 + 0.1;
		}
		if ($rotatex == 45){
			$playerx1 = $playerx1 + 0.05;
			$playerz1 = $playerz1 + 0.05;
			$x1 = $x1 + 0.05;
		}
		if ($rotatex == 90){
			$playerx1 = $playerx1 + 0.1;
			$x1 = $x1 + 0.1;
		}
		if ($rotatex == 135){
			$playerx1 = $playerx1 + 0.05;
			$playerz1 = $playerz1 - 0.05;
			$x1 = $x1 + 0.05;
		}
		if ($rotatex == 180){
			$playerz1 = $playerz1 - 0.1;
		}
		if ($rotatex == 225){
			$playerx1 = $playerx1 - 0.05;
			$playerz1 = $playerz1 - 0.05;
			$x1 = $x1 - 0.05;
		}
		if ($rotatex == 270){
			$playerx1 = $playerx1 - 0.1;
			$x1 = $x1 - 0.1;
		}
		if ($rotatex == 315){
			$playerx1 = $playerx1 - 0.05;
			$playerz1 = $playerz1 + 0.05;
			$x1 = $x1 - 0.05;
		}
		if ($translatea >= 0.7 or $keyrotc == 1){
			$keyrotc = 1;
			$translatea = $translatea - 0.02;
		}
		if ($translatea <= 0.5 or $keyrotc == 0){
			$keyrotc = 0;
			$translatea = $translatea + 0.02;
		}
		###########
		if ($rotatexa >= 20 or $keyrota == 1){
			$keyrota= 1;
			$rotatexa = $rotatexa - 2;	
		}
		if ($rotatexa <= -20 or $keyrota == 0){
			$keyrota = 0;
			$rotatexa = $rotatexa + 2;
		}
		if ($rotatexb >= 20 or $keyrotb == 1){
			$keyrotb = 1;
			$rotatexb = $rotatexb - 2;
		}
		if ($rotatexb <= -20 or $keyrotb == 0){
			$keyrotb = 0;
			$rotatexb = $rotatexb + 2;
		}
		###########
		if ($rotatexaa >= 27 or $keyrotaa == 1){
			$keyrotaa= 1;
			$rotatexaa = $rotatexaa - 3;
			
		}
		if ($rotatexaa <= 0 or $keyrotaa == 0){
			$keyrotaa = 0;
			$rotatexaa = $rotatexaa + 3;
		}
		if ($rotatexbb >= 27 or $keyrotbb == 1){
			$keyrotbb = 1;
			$rotatexbb = $rotatexbb - 3;
			
		}
		if ($rotatexbb <= 0 or $keyrotbb == 0){
			$keyrotbb = 0;
			$rotatexbb = $rotatexbb + 3;
		}
		###########
		if ($rotatexbody >= 20 or $keyrotbody == 1){
			$keyrotbody = 1;
			$rotatexbody = $rotatexbody - 1;
			
		}
		if ($rotatexbody <= 0 or $keyrotbody == 0){
			$keyrotbody = 0;
			$rotatexbody = $rotatexbody + 1;
		}
	}
	if ($char eq 's'){
		if ($rotatex >= 360){
		   $playerz1 = $playerz1 - 0.1;
	    }
	    if ($rotatex == 0){
			$playerz1 = $playerz1 - 0.1;
		}
		if ($rotatex == 45){
			$playerx1 = $playerx1 - 0.05;
			$playerz1 = $playerz1 - 0.05;
		}
		if ($rotatex == 90){
			$playerx1 = $playerx1 - 0.1;
		}
		if ($rotatex == 135){
			$playerx1 = $playerx1 - 0.05;
			$playerz1 = $playerz1 + 0.05;
		}
		if ($rotatex == 180){
			$playerz1 = $playerz1 + 0.1;
		}
		if ($rotatex == 225){
			$playerx1 = $playerx1 + 0.05;
			$playerz1 = $playerz1 + 0.05;
		}
		if ($rotatex == 270){
			$playerx1 = $playerx1 + 0.1;
		}
		if ($rotatex == 315){
			$playerx1 = $playerx1 + 0.05;
			$playerz1 = $playerz1 - 0.05;
		}
		if ($translatea >= 0.7 or $keyrotc == 1){
			$keyrotc = 1;
			$translatea = $translatea - 0.02;
		}
		if ($translatea <= 0.5 or $keyrotc == 0){
			$keyrotc = 0;
			$translatea = $translatea + 0.02;
		}
		###########
		if ($rotatexa >= 20 or $keyrota == 1){
			$keyrota= 1;
			$rotatexa = $rotatexa - 2;	
		}
		if ($rotatexa <= -20 or $keyrota == 0){
			$keyrota = 0;
			$rotatexa = $rotatexa + 2;
		}
		if ($rotatexb >= 20 or $keyrotb == 1){
			$keyrotb = 1;
			$rotatexb = $rotatexb - 2;
		}
		if ($rotatexb <= -20 or $keyrotb == 0){
			$keyrotb = 0;
			$rotatexb = $rotatexb + 2;
		}
		###########
		if ($rotatexaa >= 27 or $keyrotaa == 1){
			$keyrotaa= 1;
			$rotatexaa = $rotatexaa - 3;
			
		}
		if ($rotatexaa <= 0 or $keyrotaa == 0){
			$keyrotaa = 0;
			$rotatexaa = $rotatexaa + 3;
		}
		if ($rotatexbb >= 27 or $keyrotbb == 1){
			$keyrotbb = 1;
			$rotatexbb = $rotatexbb - 3;
			
		}
		if ($rotatexbb <= 0 or $keyrotbb == 0){
			$keyrotbb = 0;
			$rotatexbb = $rotatexbb + 3;
		}
		###########
		if ($rotatexbody >= 20 or $keyrotbody == 1){
			$keyrotbody = 1;
			$rotatexbody = $rotatexbody - 1;
			
		}
		if ($rotatexbody <= 0 or $keyrotbody == 0){
			$keyrotbody = 0;
			$rotatexbody = $rotatexbody + 1;
		}
}
	glutPostRedisplay();
}
glutInit();
glutInitDisplayMode(GLUT_DOUBLE | GLUT_RGB | GLUT_DEPTH);
glutInitWindowSize(300,300);
glutCreateWindow("3d");
glutDisplayFunc(\&display);
glEnable(GL_DEPTH_TEST);
glutKeyboardFunc(\&kb);
glutMainLoop();
  </code>
</pre>
</body>
