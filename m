Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031616;
	b=jgp+d+fyz5X0Zc6DC0gwAxQ1nM8NrdB7lgxVUfR5ffmKcFeOBtZdL07Ic1nPbSdG6nen
	 +3PslurMlngqQ0muLWLUCtrgVE1+23gTQWdOH9GQybUXs0Baekucc+an5QuCvqKIfF98a
	 s24VTBtha55VfzzJG9RfcKpCcuoYpnRNsxMQi7ih8eYCfIVXF8+KKMCKsH0ncwcLvUcHE
	 qiTSnSzsRBaZeuh4epPkKjmbf0xUywzmkj2PnOywki78vXAWQekVuf9HME9PHrnwGGuMU
	 dejt8yb5MHVf3Jkx6pYArZToW+gAUTjV2wfW9oUKG9ouBi0mQdsu2+1avsOkzsvFzyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031616;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=0p3kwj7SuY7I2xt7TGwwanISVmsnxnC173WJOOdSJu0=;
	b=A34YATyIxp7tIQd3fAfF/mysyDpr+ka9AeNq4zU/xZZDQZkwiClUx6BGncbm4bZpQ2Lj
	 nCP5Wa7qVwdQQ5lbHZP1dNYyuH11swG8134ziDmg/COJk6LUPd6NgjL/+/5QDjW91dbft
	 2EdlArWO/g6Vv/f361vx+O1QILsDf61OhGfNHAmybl9Vm00nUKmFPT3H7G+j6uYuOM3Og
	 RbxlEzH05EFOufMi92d+I80UOOQDt93l5uhhVQIlHw0zX0Ewuh8ZdDa5bKavNoZ6kZH6d
	 XedWUdsSUKzwlUs+ef+Wwy/WhnpY4VE7DPVBEMk7LsmchfofrRH9n6vDQJLJPYt0dmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=dJ8m1NsO;
	arc=none smtp.remote-ip=212.227.17.22
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6171C606A31A
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 13:13:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6171C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=dJ8m1NsO
DKIM2-Signature:  i=1; m=1; t=1798031613;
 mf=PGRlbGxlckBnbXguZGU+;
 rt=PGJwZkB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.de;
 s=s31663417:rsa-sha256:ucU223PtJu91Qsk1tEtPjgbyteKe
   8a2cfvP6otyK5T90Wg51sIT6xQ8MSmEE/f5n4E0xEvWvrx5RC0k1yrEizRIlktXvHlRSvrigD+f
   ONY6olKYV5rjLfZFSw2TqPRib+pZbsjj4QKCA3PYO9m4hJKUDU+Ff9y8Lss81jkls+925boelLc
   /2eevphXzQ0GGOMEm7yDSrclcHpGAHx1ubAXhvqZeAYQpMVelaIcyho2P2wGLXlIozEFt48RxnM
   054qfK1sDfF2Lw+hQyTpnDTrWEAGRND61Z+j00OTW6GVJ6C6Op7KJppg04m2QNjgNvVqIGTDLYs
   2ZTh0C58gmZcsg==;
Message-Instance:  m=1;
 h=sha256:
   A2Vc/LF6qaaGqdXkguaseN0ci1eZHkN18dnZO5STJrg=:
   0p3kwj7SuY7I2xt7TGwwanISVmsnxnC173WJOOdSJu0=,
  sha512:
   hH0QDT/Eafch5gKHO0T8XRkwP+zvJWDx2sap9irUlVXDM036gdLM0ZmSueXYLn3xwg0LxdlP6DQsifXRrhHBfw==:
   cLwv88lWrAHqvozUWRBbpYIzoqzkKRTA5O8hkZ0RlrFhbduAFJoKJWnpHjXbQHDFbqK+fwLqUi0GGN+Gx1zAkg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1798031580; x=1798636380; i=deller@gmx.de;
	bh=0p3kwj7SuY7I2xt7TGwwanISVmsnxnC173WJOOdSJu0=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=dJ8m1NsObsTVPma5aM77h7owce9n+y12mCHCZXPgLN4CT7sGEtuqvgasRBbh/hzm
	 /XsxbjHSLV/7z6j9/tIJZ2qb8Wtim9LvJAcZuaKkV0eABFmIfy/NO58jdMr2pL+cW
	 PNENt9d7E4tRMX8rsy2YvFgglPvtDfIVmvMz3dxsKD3P+gPPbLBxzkn3YoListBhp
	 44a2A7YotnD2rnIcTKfNkbdQ5icmknfAAwdMbXYZ+2+ZGmABabWx+sBA7ngUb+db4
	 ohPJc/H9TFuZEIahIjIqoC7bcORJQkccXDpZN+DqaOFyYlY3Ln1u9+9fkVnEmNVJA
	 U2sL1agdMXt4lYMtnw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1N7i8Y-1yS39l2Bms-00wme3; Wed, 23
 Dec 2026 14:12:59 +0100
Message-ID: <fda6ec00-b0f4-441d-b41f-1122ccbc403e@gmx.de>
Date: Wed, 23 Dec 2026 14:12:57 +0100
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND bpf-next 0/2] bpf, parisc: Add support for
 BPF_MOVSX in the JITs
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>,
 Nicholas Dudar <main.kalliope@gmail.com>
Cc: Daniel Borkmann <daniel@iogearbox.net>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>, bpf@vger.kernel.org,
 linux-parisc@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261222-parisc_bpf_jit_movsx_20261112-v1-0-6ac19397562b@gmail.com>
 <DNROY9S7E74R.3OTQO0H6W9ZWK@gmail.com>
 <CAJZwKkhAnb-bThtTRV1HjEmS+rmVi3X4tOmtgBCmynJfY_BNMw@mail.gmail.com>
 <DNRVUU3LBF4H.1MQQWXQUOUR71@gmail.com>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <DNRVUU3LBF4H.1MQQWXQUOUR71@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:gMfOmcGS6N1BZgRUzWKrjSb8DkDm3aMIRJun7yFWGvxgiiKPxVK
 MfYwvr6SWC9ZyUqBNjJpbOZ5t+Uqbjam72IsppX7l5YwBWCVkJxeg8LGCI3/pBhtZ7zjRrc
 Q5Bvt6O4eJAvnda6LAXnatrqXgja/O5meyr6BDqdmVNnUoTC4LO/zgaUo/3uaippBbecbuI
 vpQg0foteN/Dya438D5nA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:DIOpQIt3Tvc=;kIZLfxFLYAZYAghHZeh2lm02fGT
 4wOh3ETnjl6qbnlmCtHmewPN89PVV799H7y3zYqWDqMxPDK9DEHuu+v2KtgW2loKYv4k9xjsL
 itKG5z+Ld79PU7WShQHmva8cqjitVm2ecalkqWD1UnlRNWmLZWaGugyZhE56HBGwvxizUX4C9
 NtmYqYVUfoUo+8zxXyzbMoClnG3XkWlgbes/IikZV4sAaE0TgY//+2cIXj4g7DotYgUeB7quf
 vJkqrkF74dEcrABX5mIsNs2F4tNzvC6XLsMDoEFiqEkzf/TDLkkdoRQEDP6Mx5XBhEOnIwCki
 4hJz2X/5914i0tYDsawatUmZsIDgYKhByMYlWcIk+1p6/6V+aKhyobQmsxb3U1pC0IextlC/J
 LEkhmJYEtJ8yQ+1/bl6Mh4DiIwk1sgfUrlvZnL0HhZJsvDlAuwE2tEWva62icS9/tWQsdzuVR
 zVX5cG9j/6lszfnv98CPoILkgIpd4HHuerR0V2zmp4yElw3qKc4zBwD0dDxewwdOuBueDoyT8
 tb58bgC4+sZ7f5ZJGNfDFexAqBtM3KyBhVAknNlsnBRE2OoukEBH8cfEOefzgKn3keOZdU4XY
 40BYma33Sfg4uoOV5EZ/g2twfKrx6Ssbq4cVoM7AQGethu5m1jElxOI5f6Vx1+SMdXDMfto7q
 TlF4gCDCuydDAEnXGME3EXsC7FDsjGSUyK9KibTSTAEmuSLwETCTmBFK/ILoiWl4BvukETWnz
 yxt4ke9R80QIwBbxcd+KcHTCa7/73l8Rv/3tM6EqAMmTs3h1jdyNT1qNcq85YP0kKBIaxoMF+
 m5365XT9BpiC1/V3NTwnyuwqZV4FrBrkoN8v6v/lKGyJ0fqZniOSE00aH2fSecz3vv+CJcGvd
 Ct1HHKyGNo9b1k6qkZ2SLj58DmGuWSEl75TjCX5jfjzRSEEikrZQeXb63nC0D4OdTJwCDh6MZ
 8Idvfwn3y8W9vDe7277wSOe2jZG8z+bLAbzBQIGc4RUYJxAP2HhKu4kRKcbHczGvpozGQuGzz
 9lTLdowtUfLPvg8ffYuAD/rSRsUtPIflRACDmy6dIs4Oya1xFHIUCg7YBn/C2VE4kHRntsh//
 4fny4NPOv0wHo0UA08iDy43YDjUxcW4WKNQRrq1EkVayrtuCNz2k9yLMHz+1dDJO85JSDzspE
 ckeFh/938MKTxmtIIRbIy5nKxevYkQztK34Y95xqAWUK1Ff/YxQShWUg+yMZ1EpWT1oXjjQA7
 Wc7B66OhGf0BLb34s4/1dFvZl85Z2XV4t3tgOPJFwRuCiH00RgxGtebg6NzZirTFfng70wCdw
 AghUAwpgi1/W5To/iu9pLf8XHDswq3ag2a4KJ/HzDpxEFF4F2Fq7RNVERCqjCbGrcRb5yi7qw
 asyX0IO0CXBEEvnRToRH5O02TrnGGmC0PO7IsQamaBebCPGbVhjrZJWccEPjCRB5dcm/LoFiW
 /D+gUDZSndc5kQDArtG5n1v0THoB1mDvFiAsuopRnBRkGPvSWM+ailqnJKyUp40m9JF6cJ6rQ
 eGOUaZLtjkcnZaFVhh8CYY0395hKeM9cZW3b+1POYpmJzYMemhKswIkiBoap74OnjAUXDTZI/
 mok9+Q8ATKaFVltQEv7xSgnEzn/oyQDv3uBv63CoJU8tWjz7bHIvGjEqCSvEnx11EUx3GCXgD
 4E4PeCvSfcSY2drxyZ7KK7V/3wqLgwlZ1nd5spBnhvSThu6d4WfTxDLFQothfI//bP5QxS9Y6
 gXuld+3hLzyW8pZIFiVUpmm82hKGZ9+A+evfI9EtHu+IZy7Oozb1/zB36uWZv03r7I1TjM3Ze
 PTIaZbGjDTTz5DgiE5coA7d0Gghwr74cwtOPLaZTRhh/o7QOjMABIxT+knEikn1o8ZAU/Qb8H
 x4OCrZukpI3c8wHocBBJz3Mk0M8/EPzWuAjNlkEcOM0LGShzYmJHobFQLoDBRBOfv/ddG2JNC
 Ut5Ln/updA3uVOskUbnFBPiaRbfg/bI4Nq225XaBT6eADOpBqeobjgxVC+HzgITFEBr+bSXtk
 R3us5K4/hFq+89x3QP4BFKIndSGPMSdD7NIqemzFE8BrhjST0R6pvcvvNnpt5iiPcmB+v8bQx
 ZdkTPwldUPXqb1aj0ZDCZqQKueM1NjHX5dnCoIMDZet2roketl/9AvjCvmKNXER0a+e9ZVgsu
 kRiewef90rnxFkyDUGXiZXJyrekvCtqPsjwxPENfcxaB1jeYji8n2QG6e/gQGd6/lkboIAQWn
 rIgG7FUDYdoDU0c/Y2oubKitg9/6F9+s3uDZoJ0R8ptFS2/War4BfCKoyeV0E9Nc0KbGcvrhn
 6meMDvybriwKNPBj3zGDIAEFPlhFWKMTlag1ejoc65p2JyJTzS8GSqRd44cBjif1IoFJ6trq2
 LdfA8xocXH66KzoDQP3fzt32O8v/JI3ddSK2EvPt13ePFl8eYMoPKEdavtpaJhZ8knO3a4WHF
 c1Sb/IuA52lmycTOdV8icRA+iFkQUSKVAVJQ/XJ51V3uwzFpDNiXc71tzphOPhHHbBE7D8zU2
 oAAJWSATfQFoulyRLxZMjgtLV0AvhOEAw+iIsL2djFddbHh89BYMDHl8VWpA+9nt2hl6kKivA
 +ND+x9jVlCHE55TPI/L/K1L1jVONVIEzgxS80TvVhUfSiNqoXzWFQyRJte60DL/q4h9wLLdLP
 4E0UdQcjZMIvZelqaiu6nUgrT9p/2wWpyO16WrL7Jd48nBriZgMhVtc0olDhF7Tg62zRMeQMS
 FlLCfQxvYcF1g/3AfAVpCDh+SA5LVct8i30y0BrSKiDFMMPRw8mqJkyIldqtHWhAdfQ5yNQS+
 TreSuZe2ZyMok7plW/wJpvGztRXv5L+8L5uE4DSuDQewwHeDkq9TnUiWFaXFzjfuIDMON5q/j
 SdjlZM8OrRCHhNq8crcp2XlX1YB3hGD4Vs94lmM9pRJH7LmOIGYhXVN41ndllHioLH9v8r078
 pB92xzCDqZqVd9xBuQnqtm1aSn6yLqzUfCmMH7TT/ByJC/cI6UymTGrtBi/+/xXOTl0+DrqlH
 p6zzx8liKZ7QnS90Z9w7h5D3B6GOm2yokRbcoTOrx/Pl8YgEU+PZfASv2sossdpUf2CGV7GPH
 5vmFNnwkBXy5jPUX2c4nf/9e4n51VZFTfTbMAPEiFpObe/ierO1Va9ObnOcsGVjOSotBJLls1
 dJlcVlT1u6mKlx9zFCETndKunm6gx4T3GrxVV23EnZdFHu3qYFEk+wpsLZ3lHxV2QEuNL1Lmz
 rL4pvuBaes7wz8GuEP8d0D2Aa1gkqqyycG6StK6PhLGyRFKTP4bV6qpFRVpGbNXVOoQmRcTQQ
 EpwI1moCPxDfusfRiSP2VNjg+7fONBianeQzvf9xHc89RmGgF4Ve2KeW2fdipR3e8aRqDRrkU
 QYO/pT7vcMaGR7zi1sWn7xKLkHbiCxGU/lfg5KntfyJogVEfayqfdkXVOCGLD/NQ6FJdu3vmY
 stvyzNa8xrw4odJ7HuJaXlu5tWzWxD5hpURY9azzBPXVz+XrFPxc5Y92oEptyDL+5reSJqyUh
 lko9DNahy9z2aEHhZ3ssNx4W5tfqLN937a0ZhEC/A7WMxTudW3lDw+H5WXpbCwgmlmwpLdZ6H
 tHi37b/l4TTEE7CQDTPMvlgTYs3QmL1mm4LlgyZN8bEbi+ba0ZGIpGahU4tptiSNHSrD7LVnT
 aqmjsJxWeBOw88Z0NXGDw5dKqdCDD0UKzRqhrC8JyeTAb+Pt4xV3q20z5q3J/ftKvQwf5Ig7k
 IXfSQo+znT3vWpzma6esiwAWT/Y31pmFkskAd8mKOlt3PvYDIOBP38AnVhsFhnUXMvx0HSU7l
 bOI1CfQASG+iRtIv0iBC3sjNO1Qm35xrESCbXJVUUd2eSvlDpqIocktcs3PbWWE/UQV3xicVr
 h4bKZTVTnk89OA3lTZvGU34hOp/bOTmeH09hGUO2SRxZJXDyTvOikGOtPD6JKOjObk8QrY4K8
 0HxqrLGponUx6FaZroWfhu+m9MoDMIasx6fE0Ksrw14AwUBrq1m0ERhod+3AuPp8xGemMM+sy
 Y/jN5pCyU0V711qhlZfUUsAW1jefJHAgYrExo9N+f2kXx70WLIlvEmPDpGpSgxCXoYcT3vxn7
 fqkW68Hxjk6mIHZhGwwQhyAaEaTFmx4WR5rY1Sm8TDmKxfeqYnanezT9ZkL82pimUQengJY4w
 D+ituC4EAXr8BIhTntAWU+4b6iHQIdelw3YsrcmBztqu8eDjmyL+HYE2oybdD3uWJWhH6+KAo
 i3Q1LgcP9qFAWvIbAK449U7/9gDsacpMoIojXmUzsLXPL39C4sAqDwsmvwQsf8cY5kVnraID7
 UY9EOdCPUW9IhkLeZfYt75udQ8Oi1pBYh3sSDilyxDb9Mjs4vi8ECg7+b/w3raCC0V78y2WEp
 mgQ4da/pIZob/yyBgpCsRQvY3Rb7H4hITGd5FBb3Oq2dcuICIdlTDHQBSFniXreaAV+BxtfEC
 Y8vsTIeRlc9XBOAMmozsSZuMGr9cJtBLQ2tolJas5UDbsHg9Zu3f2Bd5Yjj+YnUD8EmQLIoIN
 hh7ILn5g1z6Xq13lSWKA7jJ9PI2iAG+BsBIJx/KXwquPBlKojUpNKOz6c1SJ14xFreQarJBh6
 MWHponElbEwEhCSmV2vzMMt/7sYl2vgjAhzeM/NPJkv7o+y5dS9QQaS5GgubBmMvTjGGH4EOz
 9QojKzGi14Xv5nBFTPOaxAlqTWs5r9Za0YMvuHXHSLAgFDLUtpwYfjfVVeurGj1nN6o/YD8j9
 BEXBlJb/Jm3qRmhLPlEZfshacwR3G3mqLGv/VLKkeOZeXhOrrSvxZ0Uv7beREsnxbSyCYNqek
 lrTAtLExDbOOWosXIXvwXOX+b7hccvhbJF4wE8lhbOSnM5tlYgv2O5qwULXYeH9Qn7QLLmjqn
 Pb6QK1SwbphArDeds/NOmXw/kCrVwakRslWfU0EmteV+0GoSvZCF5VXJXX1ANH4/aX+9XGqb6
 5S4BHIq1bHfDovb+kQ2S43zdQGMd2aLItYqvoNkSav6N1on0T27KnCIlSzOVNwxOzcs/A2jvD
 0QSIrTgf7B8uL7QKq2bPOFmpG9qdEf+W2qSUgceHnbrN3rjR6VWH8tvCOPJExQEdeqyMdYj8W
 bE4WWrtSjXGve7vpio17AY5N0ENHD9RAlnD7thDxlhoCQurBG5CNWs5gQ+UDWr3gdgq7EmIW0
 x4TtzZ9dW4EkDHWvVuuIriZ58Pxogocm65/hGK4gD0fL+f/UvHlWtFweChLnx6eMvLHqIfRLM
 M9EnkJl9eqh1loBiEl8BkXN1PwfGmJHscDSwkKKzVSscn861VbVbfvLPVdDHgnqauiowo8g8z
 v0YVzSZ7JCEVbYUnoq8/KctyGxireQFRwnKnUB23HyTx0CYUbLUjPAbtnEOAP7LQmpkzYVagZ
 zl6k6a7UW5AFJ+aOcOyAmO5wyrm90WDGLSB47lZrkw2VIfsK4Dcvpu6r7GHH+9jgTjKZ1IJNS
 zKrqK9bO6zzi8Ube83XUmrrDB13GWfR5Y6KYyCCyc2AAZ4AgNdl2YTgD7ewAO0EKltuamGesl
 AjTKOyar1wCrr63ZQA8445xEdaYplg9zsYbULJTnmtU1xsQYLfGaDsjpGbdhP7A4Pz8LfIlRm
 UvG7iWJoTES0by0tt3z5UyTv9yluvp7w/EEkPpOjMtKNNpIMyf6dGjVx7H8qvz90QpwxK0Ldr
 mWqk5WJjIZdJxtj8tXsOsnD5PqtuLkvkKJXrL+oFikTbML42dKL7EOZF3PRIAjdIhZgCEWXQ3
 PeUi7dWBApetdGWafxQEXq7mFOndr2VUHjbzbCwlmi6XGWEMmyq40xUJre3p2JiNYQY1uApdH
 /NrAzwWP0Ner+kmiUevQrYvoidQpv9JJseD+3u7yE5zquXWiBjRj0xym1Fen/mV1o6SQm2oQb
 0RWEJF/vBZ0BQBrMUfh13Jfns/iTOrMET5aw541/2wvRLpfoDdWBy3A4euxHyUcnD0Xbgd3k2
 xzJxaW/yGxzhcHpLzmjvyHwPqMp7MAaktUKUqX5Bl5AXKohAiG3aHfofCR1W1MfxbfyQKMKFA
 nCxLUElc498SGWhKZc9kraVD9/Y3OSxQIfgr/FJNzciJWNryi7juq2k0fGzLR6et1yZf254J/
 j5wydGCXm3/kDzm6o0Vjfr248GT96PzmYTNVADOReJP/fp7LrYwHVACg6mpyLIciWl+hQc429
 LZgOWyJlWrEeHNAiqiXKiLCsZectSUd+3x44P3vXF2w808hd2GZ56teZHyCTxcNOSs3So/yKb
 FidwPbCykYRdic2O4Jpk2qos1TPhdmZbZ0yfpkWXswRH7WMaR16FRoBp6eI6ou3N3HS0d7Z++
 sRN3nOVu7aL3BpH9p7IUBVgkj96CKythkTMkrW0pl9c4w+VF99hmaSm5G9Lc1tUwL9rN9yp3S
 S8dFt28giEU+uG5AFY+xQwcWj8QHLAgNp0vWk25/pii2Ok8blNLn7DdSVWrZAeeO58j/t1EnZ
 mJsrsMuSIyjnjmD/aeEhd/BKPtmmcV/Khe9FeIwImop/gD/hCJtEK+d1GJZsFO47QfCTD2VnU
 4cBGd/I5dI4RoCSnUgGNSJPxv3arzl4GLKSYO06Lix1KwsMiAMA0Qra6Mu3iaYWyzNNLkAyvs
 KF0gxwW3/fVGzXaNMpAd+Ar90StaPcORhvlWSjxmuYB8VTiWHnJAwrbWvJXbZprNGch37zLmP
 9ao1RNtcFaud4wNazAhC8Cwzxthu6IwaeXdyNOHpQ8GPTwjNgVTDKPaBckR9guO2VyVDq4agn
 TWXTn34kzMmx7Wk2adiToSfphNyErDTymOK5Tek/zPuczU6RsT1jYPMkBvsuNmLgzGiBqk797
 DoZSx6MOcmxWL+J1OXOZBB8hIp3n+YPtUkrZ2cq4NNoPEidsEk7zm6I5tdChiZ66vggbI7nWf
 OT/KtO5rTxg1YG/4QaAHZMEaJie86q757YvbMWTBO3kMSgFzMctnZ9Op2s8U3+R/KRF3UmXgr
 QI1WF/p+tBwqQ2VubvL54OY6IDtZP6C9ZrhqRarh6KPjN+MS6WjHI56btvEO7A/IIlu7/fgFL
 mQiE7J+VjovvxSoDOfk9IVPLKoNANMrvjN2X9Fa65DQDMkYTAvlgThnyNQZX54MCjgQhHSpJx
 Kn1qlmR5vjHhG+TRTnRe80IL2eGQc153FcX6m9T+YxrBDXLYvzdnfC1XgMQyxnOF5XtcwGUO3
 Hxn1XkdnkPc3amio8qb/j8pb9DBrStb5X4NcvAhjmYcgg+V6dp/Dtj55LDYt6Oc708F8oo47D
 orD5PC73lPUKyzostou6qf/LnfQt/R9FW0ZUpqG2FM0dsg==

On 12/23/26 07:03, Alexei Starovoitov wrote:
> On Tue, Dec 22, 2026 at 07:40 PM Nicholas Dudar <main.kalliope@gmail.com=
> wrote:
>> Done on bpf-next 204d9a62039b. Both patches apply there unchanged.
>=20
>> movsx is the only subtest whose result changes, on both kernels.
>=20
> Thanks for retesting.
> I'll wait for Helge's ack.

For the series:
Acked-by: Helge Deller <deller@gmx.de>

Thank you Alexei and Nicholas!
Helge
