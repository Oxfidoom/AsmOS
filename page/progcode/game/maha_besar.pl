#use strict;
use warnings;
use OpenGL qw(:all);
use OpenGL::GLUT qw(:all);
use Imager;
use Win32::MediaPlayer;
use Lib '.';
use display1;
use display2;
use display3;
use display99;
use display98; 

my $win = new Win32::MediaPlayer;
my $transisiaud = new Win32::MediaPlayer;
$win->load('dialog.mp3');
$transisiaud->load('transisi.mp3');
my $display = 1;
my $informaa = '';
my $texture;

my $text;
my $fasedialog = 0;
my $dialog1;
my $dialog2;
my $countdialog = 0;
my $falsedialog = 0;

my $control = 1;
my $xawan11 = -1.0;
my $xawan12 = -0.6;
my $xplayer1 = 0;
my $xplayer2 = 0.02;
my $ytransisi1 = 1;
my $ytransisi2 = 3;
my $transisikey = 0;
my $transisikey2 = 0;
my $xbapa1 = 1.02;
my $xbapa2 = 1;
my $xorang1 = -1.02;
my $xorang2 = -1;
my $keybapa = 0;
my $xbidik1 = 0;
my $xbidik2 = 0.02;
my $ybidik1 = 0.4;
my $ybidik2 = 0.42;
#my $xpa = 0;
#my $ypa = 0;
#my $yamo1 = 0.0;
#my $xamo1 = 0.0;
#my $yamo2 = 0.2;
#my $xamo2 = 0.2;
my $sot = 0;
my $cplar = 0;

my $horang1 = 100;
my $orangkondisi = 1;
my $hplayer = 100;

my $texturejagung;
my $texturelumbung;
my $texturerumah;
my $textureawan1;
my $texturechar1;
my $texturechar2;
my $texturechar1pic;
my $texturechar2pic;
my $texturetransparan;

sub teks{
	my($x,$y,$font,$teks)= @_;
	return unless defined $teks;
	glColor3f(1,1,1);
	glRasterPos2f($x,$y);
	for my $a (split //, $teks){
		glutBitmapCharacter($font,ord($a));
	}
}
sub Imager{
	my ($file) = @_;
	my $img = Imager->new(file=>$file);
	
	$img = $img->flip(dir => 'v')
	           ->convert(matrix=> [[1,0,0],[0,1,0],[0,0,1]]);
	
	my $lebar = $img->getwidth();
	my $tinggi = $img->getheight();
	
	my $raw;
	$img->write(
	data => \$raw, type => 'raw', raw_datachannel => 3
	);
	
	my ($tex) = glGenTextures_p(1);
	glBindTexture(GL_TEXTURE_2D, $tex);
	
	glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_S, GL_REPEAT);
	glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_T, GL_REPEAT);
	glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MAG_FILTER, GL_LINEAR);
	glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MIN_FILTER, GL_LINEAR);
	
	glPixelStorei(GL_UNPACK_ALIGNMENT, 1);
	
	glTexImage2D_s(GL_TEXTURE_2D, 0, GL_RGB, $lebar, $tinggi, 0, 
	               GL_RGB, GL_UNSIGNED_BYTE, $raw);
	
	return $tex;
}
sub init{
	glEnable(GL_TEXTURE_2D);
	glEnable(GL_BLEND);
	glBlendFunc(GL_SRC_ALPHA, GL_ONE_MINUS_SRC_ALPHA);
	
	$texturejagung = Imager('jagung.png');
	$texturelumbung = Imager('lumbung.png');
	$texturerumah = Imager('rumah.png');
	$textureawan1 = Imager('awan1.png');
	#$textureruangmakan = Imager('ruangmakan.png');
	
	$texturechar1 = Imager('char1.png');
	$texturechar2 = Imager('char2.png');
	$texturechar3 = Imager('char3.png');
	$texturechar1pic = Imager('char1pic.png');
	$texturechar2pic = Imager('char2pic.png');
	$texturebidik= Imager('bidik.png');
	
	$texturetransparan = Imager('transparan.png');
	$texturetransisi = Imager('transisi.png');
	
}
sub display
{
	glClearColor(0,0,0,0);
	glClear(GL_COLOR_BUFFER_BIT);
	if ($display == 1){

	glDisable(GL_TEXTURE_2D);
	teks(-0.4,-0.6,GLUT_BITMAP_HELVETICA_12,  $dialog1);
	teks(-0.4,-0.67,GLUT_BITMAP_HELVETICA_12,  $dialog2);
	teks(-0.9,0.9,GLUT_BITMAP_TIMES_ROMAN_24,  'a');
	glEnable(GL_TEXTURE_2D);
	
	display1::aa();
	if (($countdialog == 1..4 and $fasedialog == 0 and $xplayer1 >= 0.1)
	or($countdialog == 2 and $fasedialog == 1 and $xplayer1 <= -0.3)
	or($countdialog == 5 and $fasedialog == 1 and $xplayer1 <= -0.3 and $xbapa1 <= 0)
	or($countdialog == 9 and $fasedialog == 1 and $xplayer1 <= -0.3 and $xbapa1 <= 0)
	or($countdialog == 10 and $fasedialog == 1 and $xplayer1 <= -0.3 and $xbapa1 <= 0)
	){
	display1::b();
	}
	
	if (
	($countdialog == 1 and $fasedialog == 1 and $xplayer1 <= -0.3) 
	or ($countdialog == 3 and $fasedialog == 1 and $xplayer1 <= -0.3 and $xbapa1 <= 0)
	or ($countdialog == 4 and $fasedialog == 1 and $xplayer1 <= -0.3 and $xbapa1 <= 0)
	or ($countdialog == 6 and $fasedialog == 1 and $xplayer1 <= -0.3 and $xbapa1 <= 0)
	or ($countdialog == 7 and $fasedialog == 1 and $xplayer1 <= -0.3 and $xbapa1 <= 0)
	or ($countdialog == 8 and $fasedialog == 1 and $xplayer1 <= -0.3 and $xbapa1 <= 0)
	or ($countdialog == 11 and $fasedialog == 1 and $xplayer1 <= -0.3 and $xbapa1 <= 0)
	or ($countdialog == 1 and $fasedialog == 2)
	){
	display1::c();
	}
	
	if (
	($countdialog >= 5 and $fasedialog == 0)
	or ($countdialog <= 0 and $fasedialog == 0)
	or ($countdialog <= 0 and $fasedialog == 1)
	or ($countdialog >= 0 and $fasedialog == 4)
	){
	 display1::d
	}
	glBindTexture(GL_TEXTURE_2D, $textureawan1);
	glBegin(GL_POLYGON);
	glTexCoord2f(1,1);glVertex2f($xawan11,0.7);
	glTexCoord2f(1,0);glVertex2f($xawan11,0.55);
	glTexCoord2f(0,0);glVertex2f($xawan12,0.55);
	glTexCoord2f(0,1);glVertex2f($xawan12,0.7);
	glEnd();
	glBindTexture(GL_TEXTURE_2D, $texturechar1);
	glBegin(GL_POLYGON);
	glTexCoord2f(1,1);glVertex2f($xplayer1,-0.23);
	glTexCoord2f(1,0);glVertex2f($xplayer1,-0.3);
	glTexCoord2f(0,0);glVertex2f($xplayer2,-0.3);
	glTexCoord2f(0,1);glVertex2f($xplayer2,-0.23);
	glEnd();
	glBindTexture(GL_TEXTURE_2D, $texturechar2);
	glBegin(GL_POLYGON);
	glTexCoord2f(1,1);glVertex2f($xbapa1,-0.23);
	glTexCoord2f(1,0);glVertex2f($xbapa1,-0.3);
	glTexCoord2f(0,0);glVertex2f($xbapa2,-0.3);
	glTexCoord2f(0,1);glVertex2f($xbapa2,-0.23);
	glEnd();

	}
	if ($display == 2){
		glDisable(GL_TEXTURE_2D);
	    teks(-0.4,-0.6,GLUT_BITMAP_HELVETICA_12,  $dialog1);
	    teks(-0.4,-0.67,GLUT_BITMAP_HELVETICA_12,  $dialog2);
	    teks(-0.9,0.9,GLUT_BITMAP_TIMES_ROMAN_24,  'a');
	    glEnable(GL_TEXTURE_2D);
		display2::ab();
	if (($countdialog == 1..4 and $fasedialog == 0 and $xplayer1 >= 0.1)
	or($countdialog == 2 and $fasedialog == 1 and $xplayer1 <= -0.3)
	or($countdialog == 5 and $fasedialog == 1 and $xplayer1 <= -0.3 and $xbapa1 <= 0)
	or($countdialog == 9 and $fasedialog == 1 and $xplayer1 <= -0.3 and $xbapa1 <= 0)
	or($countdialog == 10 and $fasedialog == 1 and $xplayer1 <= -0.3 and $xbapa1 <= 0)
	or($countdialog == 2 and $fasedialog == 2)
	or($countdialog == 3 and $fasedialog == 2)
	or($countdialog == 4 and $fasedialog == 2)
	or($countdialog == 6 and $fasedialog == 2)
	){
	display1::b();
	}
	
	if (
	($countdialog == 1 and $fasedialog == 1 and $xplayer1 <= -0.3) 
	or ($countdialog == 3 and $fasedialog == 1 and $xplayer1 <= -0.3 and $xbapa1 <= 0)
	or ($countdialog == 4 and $fasedialog == 1 and $xplayer1 <= -0.3 and $xbapa1 <= 0)
	or ($countdialog == 6 and $fasedialog == 1 and $xplayer1 <= -0.3 and $xbapa1 <= 0)
	or ($countdialog == 7 and $fasedialog == 1 and $xplayer1 <= -0.3 and $xbapa1 <= 0)
	or ($countdialog == 8 and $fasedialog == 1 and $xplayer1 <= -0.3 and $xbapa1 <= 0)
	or ($countdialog == 11 and $fasedialog == 1 and $xplayer1 <= -0.3 and $xbapa1 <= 0)
	or ($countdialog == 1 and $fasedialog == 2)
	or($countdialog == 5 and $fasedialog == 2)
	or($countdialog == 7 and $fasedialog == 2)
	){
	display1::c();
	}
	
	if (
	($countdialog >= 5 and $fasedialog == 0)
	or ($countdialog <= 0 and $fasedialog == 0)
	or ($countdialog <= 0 and $fasedialog == 1)
	or ($countdialog >= 0 and $fasedialog == 4)
	){
	 display1::d();
	}
	}
	if ($display == 3){
		glDisable(GL_TEXTURE_2D);
	    teks(-0.4,-0.6,GLUT_BITMAP_HELVETICA_12,  $dialog1);
	    teks(-0.4,-0.67,GLUT_BITMAP_HELVETICA_12,  $dialog2);
	    teks(-0.9,0.9,GLUT_BITMAP_TIMES_ROMAN_24,  $display);
	    glEnable(GL_TEXTURE_2D);
	display3::ac();
	glBindTexture(GL_TEXTURE_2D, $texturechar1);
	glBegin(GL_POLYGON);
	glTexCoord2f(1,1);glVertex2f($xplayer1,-0.23);
	glTexCoord2f(1,0);glVertex2f($xplayer1,-0.3);
	glTexCoord2f(0,0);glVertex2f($xplayer2,-0.3);
	glTexCoord2f(0,1);glVertex2f($xplayer2,-0.23);
	glEnd();
	}
	if ($display == 99){
		glDisable(GL_TEXTURE_2D);
	    teks(-0.4,-0.6,GLUT_BITMAP_HELVETICA_12,  $dialog1);
	    teks(-0.4,-0.67,GLUT_BITMAP_HELVETICA_12,  $dialog2);
	    teks(-0.9,0.9,GLUT_BITMAP_TIMES_ROMAN_24,  $display);
	    glEnable(GL_TEXTURE_2D);
	display99::a99();
	glBindTexture(GL_TEXTURE_2D, $texturechar1);
	glBegin(GL_POLYGON);
	glTexCoord2f(1,1);glVertex2f($xplayer1,-0.23);
	glTexCoord2f(1,0);glVertex2f($xplayer1,-0.3);
	glTexCoord2f(0,0);glVertex2f($xplayer2,-0.3);
	glTexCoord2f(0,1);glVertex2f($xplayer2,-0.23);
	glEnd();
	}
	if ($display == 98){
		glDisable(GL_TEXTURE_2D);
	    #teks(-0.4,-0.6,GLUT_BITMAP_HELVETICA_12,  $dialog1);
	    #teks(-0.4,-0.67,GLUT_BITMAP_HELVETICA_12,  $dialog2);
	    #teks(-0.9,0.9,GLUT_BITMAP_TIMES_ROMAN_24,  $xbidik1);
		#teks(-0.9,0.8,GLUT_BITMAP_TIMES_ROMAN_24,  $xbidik2);
		#teks(-0.9,0.7,GLUT_BITMAP_TIMES_ROMAN_24,  $ybidik1);
		#teks(-0.9,0.6,GLUT_BITMAP_TIMES_ROMAN_24,  $ybidik2);
		#teks(-0.9,0.5,GLUT_BITMAP_TIMES_ROMAN_24,  $xplayer1);
		#teks(-0.9,0.6,GLUT_BITMAP_TIMES_ROMAN_24,  $cplar);
		#teks(-0.9,0.5,GLUT_BITMAP_TIMES_ROMAN_24,  $xorang1);
		#teks(-0.9,0.4,GLUT_BITMAP_TIMES_ROMAN_24,  $xorang2);
		teks(-0.9,0.4,GLUT_BITMAP_TIMES_ROMAN_24,  "Pembeli");
		teks(-0.9,0.3,GLUT_BITMAP_TIMES_ROMAN_24,  $hplayer);
	    glEnable(GL_TEXTURE_2D);
	display98::a98();
	#$xpa = $xbidik1 / $xplayer2 ;
	#$ypa = $ybidik1 / 0.25;
	#$xpa = $xpa / 50;
	#$ypa = $ypa / 50;
	$cplar = $xplayer1 + $xplayer2;
	if ((abs($xorang2 - $xbidik1) < 0.01 and abs(-0.3 - $ybidik1) < 0.01 and $sot >= 1)or (abs($xorang2 - $xbidik1) < 0.01 and abs(-0.22 - $ybidik2) < 0.01 and $sot >= 1 )or (abs($xorang2 - $xbidik1) < 0.01 and abs(-0.24 - $ybidik1) < 0.01 and $sot >= 1)or (abs($xorang2 - $xbidik1) < 0.01 and abs(-0.26 - $ybidik1) < 0.01 and $sot >= 1)or (abs($xorang2 - $xbidik1) < 0.01 and abs(-0.28 - $ybidik1) < 0.01 and $sot >= 1)){
		$horang1 = $horang1 - 0.05;
	}
	if (abs($xorang2 - $xplayer1) < 0.01){
		$hplayer = $hplayer - 0.05;
	}
	if (abs($xorang1 - $xplayer2) < 0.01){
		$hplayer = $hplayer - 0.05;
	}
	if (abs(($xorang1 + $xorang2) - ($xplayer2 + $xplayer1)) < 0.01 ){
		$hplayer = $hplayer - 0.05;
	}
	if ($horang1 <= 0 and $orangkondisi == 1){
		$orangkondisi = 0;
	}
	#if ($xplayer1 <= 0){
		#if ($xplayer2 < $xorang1){
		#$display = 98;
		#$xorang1 = -1.02;
		#$xorang2 = -1;
		#$horang1 = 100;
	#}
	#}
	#if ($xplayer1 >= 0){
	if ($xplayer2 < $xorang1){
		$xorang1 = $xorang1 - 0.00012;
        $xorang2 = $xorang2 - 0.00012;
		#$xplayer1 = $xplayer1 + 0.00012;
		#$xplayer2 = $xplayer2 + 0.00012;
	}
	if ($xplayer1 > $xorang2){
		
		$xorang1 = $xorang1 + 0.00012;
        $xorang2 = $xorang2 + 0.00012;
		#$xplayer1 = $xplayer1 + 0.00012;
		#$xplayer2 = $xplayer2 + 0.00012;
		#if (abs($xplayer1 - $xorang2) < 0.01 or $xplayer1 - $xorang1 < 0.01){
		#$hplayer = $hplayer - 0.05;
		#$xplayer1 = $xplayer1 + 0.00012;
		#$xplayer2 = $xplayer2 + 0.00012;
	#}
	}
	#}
	if ($horang1 >= 1 and $orangkondisi == 1){
		glBindTexture(GL_TEXTURE_2D, $texturechar3);
	glBegin(GL_POLYGON);
	glTexCoord2f(1,1);glVertex2f($xorang1,-0.23);
	glTexCoord2f(1,0);glVertex2f($xorang1,-0.3);
	glTexCoord2f(0,0);glVertex2f($xorang2,-0.3);
	glTexCoord2f(0,1);glVertex2f($xorang2,-0.23);
	glEnd();
	glDisable(GL_TEXTURE_2D);
	teks(-0.9,0.2,GLUT_BITMAP_TIMES_ROMAN_24,  "Penjual");
	teks(-0.9,0.1,GLUT_BITMAP_TIMES_ROMAN_24,  $horang1);
	glEnable(GL_TEXTURE_2D);
	}
	
	glBindTexture(GL_TEXTURE_2D, $texturechar1);
	glBegin(GL_POLYGON);
	glTexCoord2f(1,1);glVertex2f($xplayer1,-0.23);
	glTexCoord2f(1,0);glVertex2f($xplayer1,-0.3);
	glTexCoord2f(0,0);glVertex2f($xplayer2,-0.3);
	glTexCoord2f(0,1);glVertex2f($xplayer2,-0.23);
	glEnd();
	glBindTexture(GL_TEXTURE_2D, $texturebidik);
	glBegin(GL_POLYGON);
	glTexCoord2f(1,1);glVertex2f($xbidik1,$ybidik1);
	glTexCoord2f(1,0);glVertex2f($xbidik1,$ybidik2);
	glTexCoord2f(0,0);glVertex2f($xbidik2,$ybidik2);
	glTexCoord2f(0,1);glVertex2f($xbidik2,$ybidik1);
	glEnd();
	
	}
	glBindTexture(GL_TEXTURE_2D, $texturetransisi);
	glBegin(GL_POLYGON);
	glTexCoord2f(1,1);glVertex2f(1,$ytransisi1);
	glTexCoord2f(1,0);glVertex2f(1,$ytransisi2);
	glTexCoord2f(0,0);glVertex2f(-1,$ytransisi2);
	glTexCoord2f(0,1);glVertex2f(-1,$ytransisi1);
	glEnd();
    
	glutSwapBuffers();
}
sub keyboard{
	my ($keys) = @_;
	my $char = chr($keys);
	#################################
	if ($char eq 'e'){
		$countdialog = $countdialog + 1;
		$falsedialog = 1;
		$win->seek(0);
	    $win->play;
	    $win->volume(200);
	}
	###############fase 0
	if ($countdialog == 1 and $xplayer1 >= 0.1 and $fasedialog == 0){
		$dialog1 = "anginnya kencang sekali, sepertinya angin ini sampai desa,";
		$dialog2 = "mungkin karena ini hampir bulan maret,";
		$informaa = '';
		$control = 0;
	}
	if ($countdialog == 2 and $xplayer1 >= 0.1 and $fasedialog == 0){
		$dialog1 = 'semoga saja tidak sampai merusak ladang, ';
	    $dialog2 = 'jagung jagung ini sudah waktunya panen juga, besok aku akan meminta';
		$control = 0;
	}
	if ($countdialog >= 3 and $xplayer1 >= 0.1 and $fasedialog == 0){
		$dialog1 = 'beberapa orang untuk membantu memanen sebelum angin ini merusaknya';
	    $dialog2 = ' ';
		$control = 0;
	}
	if ($countdialog >= 4 and $xplayer1 >= 0.1 and $fasedialog == 0){
		$dialog1 = 'untuk sekarang aku akan mandi terlebih dahulu ';
	    $dialog2 = 'sebelum waktu mulai bergerak ke malam';
		$control = 0;
	}
	if ($countdialog >= 5 and $xplayer1 >= 0.1 and $fasedialog == 0){
		$dialog1 = ' ';
	    $dialog2 = ' ';
		$fasedialog = 1;
		$control = 1;
		$countdialog = 0;
	}
	##############fase 1
	if ($countdialog == 1 and $xplayer1 <= -0.3 and $fasedialog == 1){
		$dialog1 = 'heeeeeyy...';
	    $dialog2 = ' ';
		$control = 0;
		$keybapa = 1;
	}
	if ($countdialog == 2 and $xplayer1 <= -0.3 and $fasedialog == 1){
		$dialog1 = '...?';
	    $dialog2 = ' ';
		$control = 0;
	}
	if ($countdialog == 3 and $xplayer1 <= -0.3 and $fasedialog == 1 and $xbapa1 <= 0){
		$dialog1 = 'selamat sore saudaraku, dengan berat hati kami ingin';
	    $dialog2 = 'meminta izin untuk bisa menginap satu malam saja,';
		$control = 0;
	}
	if ($countdialog == 4 and $xplayer1 <= -0.3 and $fasedialog == 1  and $xbapa1 <= 0){
		$dialog1 = 'itupun jika diizinkan, namun kami tak memaksa jika';
	    $dialog2 = 'saudara sendiri tidak mengizinkannya.';
		$control = 0;
	}
	if ($countdialog == 5 and $xplayer1 <= -0.3 and $fasedialog == 1  and $xbapa1 <= 0){
		$dialog1 = 'siapa kalian?';
	    $dialog2 = ' ';
		$control = 0;
	}
	if ($countdialog == 6 and $xplayer1 <= -0.3 and $fasedialog == 1  and $xbapa1 <= 0){
		$dialog1 = 'kami dalam perjalanan pulang kedesa kami di plosok moth ';
	    $dialog2 = 'sebelumnya kami beribadah di bukit dibelakang sana';
		$control = 0;
	}
	if ($countdialog == 7 and $xplayer1 <= -0.3 and $fasedialog == 1  and $xbapa1 <= 0){
		$dialog1 = 'namun saat tuhan menemui kami, tenda tenda terguyur hujan deras,';
	    $dialog2 = 'kami terpaksa turun mencari tempat teduh,';
		$control = 0;
	}
	if ($countdialog == 8 and $xplayer1 <= -0.3 and $fasedialog == 1  and $xbapa1 <= 0){
		$dialog1 = 'hari mulai gelap, angin angin juga sedikit lebih kencang,';
	    $dialog2 = 'kami takut akan ada hujan yang lebih besar.';
		$control = 0;
	}
	if ($countdialog == 9 and $xplayer1 <= -0.3 and $fasedialog == 1  and $xbapa1 <= 0){
		$dialog1 = '...';
	    $dialog2 = '';
		$control = 0;
	}
	if ($countdialog == 10 and $xplayer1 <= -0.3 and $fasedialog == 1  and $xbapa1 <= 0){
		$dialog1 = 'silahkan saja, saya tidak keberatan jika kalian akan menginap';
	    $dialog2 = 'sebelum masuk silahkan bersihkan diri kalian dulu, toilet ada dibelakang ini';
		$control = 0;
	}
	if ($countdialog == 11 and $xplayer1 <= -0.3 and $fasedialog == 1  and $xbapa1 <= 0){
		$dialog1 = 'terimakasih saudaraku, kami berhutang budi';
	    $dialog2 = '';
		$control = 0;
	}
	if ($countdialog >= 12 and $xplayer1 <= -0.3 and $fasedialog == 1  and $xbapa1 <= 0){
		$dialog1 = ' ';
	    $dialog2 = ' ';
		$control = 0;
		$transisikey2 = 1;
		$display = 2;
		$fasedialog = 2;
		$countdialog = 0;
	}
	########################fase 2
	if ($countdialog == 1 and $fasedialog == 2){
		$dialog1 = 'enak sekali makanannya';
	    $dialog2 = '';
		$control = 0;
	}
	if ($countdialog == 2 and $fasedialog == 2){
		$dialog1 = 'terimakasih, bebrapa bahan makanan sudah hampir habis, masakan ';
	    $dialog2 = 'ini saja yang bisa saya masak,';
		$control = 0;
	}
	if ($countdialog == 3 and $fasedialog == 2){
		$dialog1 = 'sebentar lagi saya akan pergi kedesa untuk membeli beberapa bahan masakan,';
	    $dialog2 = 'tidak jauh dari rumah ini,';
		$control = 0;
	}
	if ($countdialog == 4 and $fasedialog == 2){
		$dialog1 = 'jika kalian ingin sedikit berjalan jalan dan mengunjungi desa,';
	    $dialog2 = 'bisa ikut dengan saya setelah angin ini sedikit mereda';
		$control = 0;
	}
	if ($countdialog == 5 and $fasedialog == 2){
		$dialog1 = 'kami ingin sekali, sebelum kita bersiap siap kami ingin meminta izin';
	    $dialog2 = 'untuk meminjam ruang ibadah sebentar saja,';
		$control = 0;
	}
	if ($countdialog == 6 and $fasedialog == 2){
		$dialog1 = 'saya tidak memiliki ruang ibadah, didesa ada satu rumah, biasanya digunakan';
	    $dialog2 = 'warga untuk beribadah kalian juga dapat beribadah disana juga ';
		$control = 0;
	}
	if ($countdialog == 7 and $fasedialog == 2){
		$dialog1 = 'baiklah jika begitu, kami akan bersiap siap dulu';
	    $dialog2 = '';
		$control = 0;
	}
	if ($countdialog >= 8 and $fasedialog == 2){
		$dialog1 = ' ';
	    $dialog2 = ' ';
		$control = 1;
		$transisikey2 = 1;
		$display = 3;
		$fasedialog = 3;
	}
	##############control 
	if ($char eq 's'){
		$sot = 1.2;
	}
	if ($char eq 'j' and $control == 1){
		$xbidik1 = $xbidik1 - 0.02;
		$xbidik2 = $xbidik2 - 0.02;
	} 
	if ($char eq 'l' and $control == 1){
		$xbidik1 = $xbidik1 + 0.02;
		$xbidik2 = $xbidik2 + 0.02;
	} 
	if ($char eq 'i' and $control == 1){
		$ybidik1 = $ybidik1 + 0.02;
		$ybidik2 = $ybidik2 + 0.02;
	} 
	if ($char eq 'k' and $control == 1){
		$ybidik1 = $ybidik1 - 0.02;
		$ybidik2 = $ybidik2 - 0.02;
	} 
	if ($char eq 'a' and $control == 1){
	#####display1
	if ($xplayer1 <= -0.6 and $display == 1){
		$xplayer1 = $xplayer1 + 0;
		$xplayer2 = $xplayer2 + 0;
	}
	if ($xplayer1 >= -0.6 and $display == 1){
		$xplayer1 = $xplayer1 - 0.02;
		$xplayer2 = $xplayer2 - 0.02;
	}
	####display 3
	if ($xplayer1 <= -0.9 and $display == 3){
		$xplayer1 = $xplayer1 + 0;
		$xplayer2 = $xplayer2 + 0;
	}
	if ($xplayer1 >= -0.9 and $display == 3){
		$xplayer1 = $xplayer1 - 0.02;
		$xplayer2 = $xplayer2 - 0.02;
	}
	###display99
	if ($xplayer1 <= -1.5 and $display == 99){
		$xplayer1 = $xplayer1 + 0;
		$xplayer2 = $xplayer2 + 0;
	}
	if ($xplayer1 >= -1.5 and $display == 99){
		$xplayer1 = $xplayer1 - 0.02;
		$xplayer2 = $xplayer2 - 0.02;
	}
	if ($xplayer1 <= -1.1 and $display == 99){
		$display = 3;
		$xplayer1 = 1.2;
		$xplayer2 = 1.22;
	}
	###display98
	if ($xplayer1 <= -1.5 and $display == 98){
		$xplayer1 = $xplayer1 + 0;
		$xplayer2 = $xplayer2 + 0;
	}
	if ($xplayer1 >= -1.5 and $display == 98){
		$xplayer1 = $xplayer1 - 0.02;
		$xplayer2 = $xplayer2 - 0.02;
	}
	if ($xplayer1 <= -1.1 and $display == 98){
		$display = 99;
		$xplayer1 = 1.2;
		$xplayer2 = 1.22;
	}
	}
	if ($char eq 'd' and $control == 1){
	#####display1
	if ($xplayer1 >= 0.6 and $display == 1){
		$xplayer1 = $xplayer1 + 0;
		$xplayer2 = $xplayer2 + 0;
	}
	if ($xplayer1 <= 0.6 and $display == 1){
		$xplayer1 = $xplayer1 + 0.02;
		$xplayer2 = $xplayer2 + 0.02;
	}
	######display 3
	if ($xplayer1 >= 1.5 and $display == 3){
		$xplayer1 = $xplayer1 + 0;
		$xplayer2 = $xplayer2 + 0;
	}
	if ($xplayer1 <= 1.6 and $display == 3){
		$xplayer1 = $xplayer1 + 0.02;
		$xplayer2 = $xplayer2 + 0.02;
	}
	if ($xplayer1 >= 1 and $display == 3){
		$display = 99;
		$xplayer1 = -1.2;
		$xplayer2 = -1.22;
	}
	###display 99
	if ($xplayer1 >= 1.5 and $display == 99){
		$xplayer1 = $xplayer1 + 0;
		$xplayer2 = $xplayer2 + 0;
	}
	if ($xplayer1 <= 1.6 and $display == 99){
		$xplayer1 = $xplayer1 + 0.02;
		$xplayer2 = $xplayer2 + 0.02;
	}
	if ($xplayer1 >= 1 and $display == 99){
		$display = 98;
		$xplayer1 = -1.2;
		$xplayer2 = -1.22;
	}
	###display 98
	if ($xplayer1 >= 1.5 and $display == 98){
		$xplayer1 = $xplayer1 + 0;
		$xplayer2 = $xplayer2 + 0;
	}
	if ($xplayer1 <= 1.6 and $display == 98){
		$xplayer1 = $xplayer1 + 0.02;
		$xplayer2 = $xplayer2 + 0.02;
	}
	}
	###################informaa
	if ($xplayer1 >= 0.1 and $falsedialog == 0 and $fasedialog == 0){
		$dialog1 = '!';
		$dialog2 = '';
		$countdialog = 0;
		$informaa = '[press E to dialog]';
	}
	if ($xplayer1 <= -0.3 and $falsedialog == 0 and $fasedialog == 1){
		$dialog1 = '!';
		$dialog2 = '';
		$countdialog = 0;
		$informaa = '[press E to dialog]';
	}
	if ($falsedialog == 0 and $fasedialog == 2){
		$dialog1 = '!';
		$dialog2 = '';
		$countdialog = 0;
		$informaa = '[press E to dialog]';
	}
	if ((($xplayer1 <= 0.1 and $falsedialog == 1)and ($xplayer1 >= -0.3 and $falsedialog == 1)) or (($xplayer1 <= 0.1 and $falsedialog == 0) and ($xplayer1 >= -0.3 and $falsedialog == 0))){
		$dialog1 = '';
		$dialog2 = '';
		$falsedialog = 0;
		$countdialog = 0;
		$informaa = '';
	}
	
	glutPostRedisplay();
}
sub idle{
	$sot = $sot - 0.01;
	if ($sot <= 0){
		$sot = 0;
	}
	$xawan11 = $xawan11 + 0.00001;
	$xawan12 = $xawan12 + 0.00001;
	if ($xawan11 eq 1.0){
		$xawan12 = -1.6;
		$xawan11 = -1.0;
	}
	if ($keybapa == 1){
		$xbapa1 = $xbapa1 - 0.001;
		$xbapa2 = $xbapa2 - 0.001;
	}
	if ($xbapa1 <= 0 and $xbapa1 >= -0.2){
		$keybapa = 0;
	}
	#if ($xplayer1 >= -0.4 and $display == 98){
	#	$xorang1 = $xorang1 + 0.00012;
	#	$xorang2 = $xorang2 + 0.00012;
	#}
	if ($xbapa1 >= 0 and $fasedialog == 1 and $countdialog >= 2){
		$countdialog = 2;
	}
	if ($transisikey == 0 and $transisikey2 == 1){
		$ytransisi1 = $ytransisi1 - 0.005;
		$ytransisi2 = $ytransisi2 - 0.005;
		$countdialog = 0;
	}
	if ($ytransisi1 <= -1){
		$ytransisi1 = -1;
		$ytransisi2 = 1;
		$transisikey = 1;
		$transisiaud->play;
		$transisiaud->volume(100);
	}
	if ($transisikey == 1){
		$ytransisi1 = $ytransisi1 + 0.005;
		$ytransisi2 = $ytransisi2 + 0.005;
	}
	if ($ytransisi1 >= 1){
		$ytransisi1 = 1;
		$ytransisi2 = 3;
		$transisikey = 0;
		$transisikey2 = 0;
		if ($countdialog >= 12 and $xplayer1 <= -0.3 and $fasedialog == 1  and $xbapa1 <= 0){
			$display = 2;
			$falsedialog = 1;
		}
	}
	glutPostRedisplay();
}
glutInit();
glutInitDisplayMode(GLUT_SINGLE | GLUT_RGB);
glutInitWindowSize(700,500);
glutCreateWindow("Maha Besar");
init();
display1::inita();
display2::initb();
display3::initc();
display99::init99();
display98::init98();
glutKeyboardFunc(\&keyboard);
glutIdleFunc(\&idle);
glutDisplayFunc(\&display);
glutMainLoop();
