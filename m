Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796346691;
	b=gp5j1bkuWeNBeB2EVLFVLEEnRgv10n7lfl43EQdy0/1364PhtJQJMmKn8ERjfe8EOb2h
	 l2xCP/ni1Ab2lXBpXMi6a5+83IXLoRgSAUtt+0R+PZuDRDQ4Cc6ekduyrJMu/hZv1XHk3
	 aa3O3qCVyZmMxe7H57Th5GhyU6V18vBjP5zQ3u+Cd4lHfWMZYWrTai3T86EmaxAJ42G3D
	 AikBpxyoJIMwmtM3Bgl7+egpP8nVC++UF6Kquvm4gLF/nwIfChJWQkQkKHKuJr5Ts2aTt
	 wy6FSZc4UzYY/lF0QWlASobQAeeMOSzsSnhlFm5cUxAqknAmakqasIimKFp9yQiJ4Dw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796346691;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=F41ljK1WzJ2C9+OrA98qJuDTgHwoeZWbmseXm0AeGaE=;
	b=lUxcTFW9VhamRVIBKQKKfQW5VESK/pMUwxWXvnDLRPNPBtlvSjxllt/QEOqJDZK2SHBV
	 oWIVVYGUmjPwr97CaMXuObScUh/WlW4S7B80HxBXX/KPTvm6w8AnfPBzI6Be1grDBcUSF
	 Um6KBsG9N7oHsCHmcLKzo8XW0lB1Xsc2ef9mg55BlAT12vlP2IYfoX+prhZ4FpgQIvpLZ
	 3TZ6xp+Xa7dob6QhyIMFAOxqCK6L1nd7sInFTlZlpGOlzObmddy+4R2D5UThd28U1+UH5
	 gb0fq4DYsSAcesR4SGD+udJYjUOQb0N4bzGM0uYXq5nzibW5Q/iYc7B6ApggSClM7wA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UHiQGDpg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82770606A322
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 01:11:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82770606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UHiQGDpg
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-86156cf8a7eso1215941a34.1
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 17:11:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796346690; cv=none;
        d=google.com; s=arc-20260327;
        b=cFYp6nB0xcZTEgZp1SISVwrObgKLGidlB+gxylBxqzvhIjp7TA5Qk09CkPAxDeieoX
         QxZiTzawvKEdJ1m9rapRvjncSRBOHgHQdLNQtsYHICYU8P/GoU+eXPhPsV7/t1KRlotC
         ia5u53fUypc1zydopW8xJ6R+eyrrQcjA1cL/NJvYfdGmEK3ZfrQA+I6lx+scyokSoUD0
         v/SO0ltd+m1U9NKxgCdgoCD/p+2eQYGx7ju6A4bVdR/2DOg/fa+U0nqOl50mjtAqv1lf
         JmXdCsK0Oo09lzQtX+skjqhveeM/+LCEy/cXySRASPG1O1Gb7C9b0t2iCXPFAzuywd0v
         +v+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=F41ljK1WzJ2C9+OrA98qJuDTgHwoeZWbmseXm0AeGaE=;
        fh=G+orL8sOZAFTkcWXXPV/PWBcra+e4mmfgr/Mu5rkMyk=;
        b=QhEV5b6wdDaHq9A2uQ/g79x4NmCeBFEEAhDNOQD4hzCvYjLvG/1mbD6WsyqmvkcSbr
         KkY7qfV7R30GOzP/pEDpfy5NoFrjIxwnQ5AWcs+uLNogW7fFSqUC7RBtRm2HzL3/GVxu
         j6cUj6ru+7MliIh9gTS0/j9X1iif2EvZOTfy6ze6ceiL/0LhShcqf9tm6kTv0Cv/G69L
         kDoXs+sj0fVl/EfrFwwLpgOngxmdIXbYX69TBxPRIdBxtQNfIDgUw6r8Ln7C13tFbRmT
         kpx/6OTC9NUy1Alek8LVHhvfKOSOquSECGO0gRIgEObPgGSOXP1pInC051G5yA85cL0I
         yuEw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796346690; x=1796951490; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=F41ljK1WzJ2C9+OrA98qJuDTgHwoeZWbmseXm0AeGaE=;
        b=UHiQGDpgTIsTODaTVB2GYl5GoGUEK5pF5mrhZdXn6X02kLnMYCh87/jNeNIJCyKLfb
         6E/hS2ri/YREbZvNOar70VveB0kYrrnhv81Za6E5fHHW5VQrGS6S8Y0YREU8bN9HXBzb
         5DZ8iQ4NdsC4iKHNyJtCeUwQhlGjHTeoXndiB1KBbUTuMGwWIMgHH54YJYcaOW0pbHvv
         Mh7sB+RYxafraFFubhw2swplM0RSqBpxaRjLKCrrv66XF4m7joQ13cW0ECf6hlBPSj6K
         q+S+Solp1HB6t+dKWuo3SE9S4RPr8XSgLavuRfig82LIE8sF4696WVXqx2mx8uMmbjou
         DnPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796346690; x=1796951490;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F41ljK1WzJ2C9+OrA98qJuDTgHwoeZWbmseXm0AeGaE=;
        b=MPdeMTVJFZ/EjS3KWAwKBUjD0jsuMjEDSt3SbFiqqz8+d4ldh/IDS9i6Ilq+UxDsX4
         IRUpVR1UBcegbLtwOr9zkud27wfdYuIloW0kDt/o7VEqApKfBONPrwogseark5aO/d9/
         wQ7PDEWUVt/PGAbPl+jNDmi9wg4rhfi3E9ACo0Z2DqQDVL+DylK5+J28/6PeK+3QAIA2
         DjNqlp2S0RF5EjrhVboXs+OeUhMsZFCMr3tY1yUWHVJEXs9XYNs4kBvWGj0Lhx8nYAFt
         9GQLVtTvbhyi2mN+aBBjPZ82IXMHTuJvENl2JmMNOG1WLqnibFFjoLsit9NDpEPxfzNv
         KZSg==
X-Forwarded-Encrypted: i=1; AL+hErFfjKYE89E8THd2P8o3WSbpcDPcOt+C/yse+iY7+PZhs6ns7Co5z8eFX7zmgj7ivC2BICU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9HypfDilbsc5oq7gnM9l4JK0vh0ioMM0tAT00KTgGDhg5W55G7
	9mBL7lY9R2N9vTcTU/3mxjT9YgWiz3eYnTNd7CX21cP9kBR18CDKk66R4N1yg6rFNZjcBDY7JS1
	dsV8kHQCNSlmmim3qTAevwQzfSypljAU=
X-Gm-Gg: AZFdTZciYljwVgmGE9xNaRXGpYS2R6gXFloy56aoDOy3R116fEqbjrv62NGVYgaAhqM
	QsT7qubqqJpfEa9K6CrfxPPiu4fx+wkv37jaudrb9X2g4Agt73Q5RF6L/yh0foOEfEkrzgfgKZs
	Z9JxAx4jqNZ7rbGsaa1v4QO4dGvOtkOLqEvYr5D9LFRQ48B2H64DL9yiytCgvkntnTAzVOW6hWS
	tmRrduwvU6849N9RfPRW4/neYg9Ltgr6yNJcMu9mvurj1ht4vOJCBSRqm4TPJEhbrIwGyxxkQJV
	S7COzolX5yiHLg2C4Xg5733gbNlDdnIMwBNZK/9yupM8zHNjRj8RUrwOrtmMTNoWy+Z0GhEBbhJ
	gOdASWtF+tD9TPDly4UnmoNMTYpu5ozleu4GMg7A=
X-Received: by 2002:a05:6820:162a:b0:71b:7a7e:3651 with SMTP id
 006d021491bc7-71bf1ab8636mr303207eaf.5.1796346690558; Thu, 03 Dec 2026
 17:11:30 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130140332.80373-1-flyingpeng@tencent.com>
 <DN92K6ZOESRF.3F4B146XQP25R@gmail.com> <CAPm50aKE55mmQ6wmaJVcJxY-e+TK1N9p9CEwFu==aadr-NnKsw@mail.gmail.com>
 <cd92450a-b149-425e-b4f6-397c1d0479e4@gmail.com> <DNASSOF0GVMD.AAPF3FCZ8AHQ@gmail.com>
In-Reply-To: <DNASSOF0GVMD.AAPF3FCZ8AHQ@gmail.com>
From: Hao Peng <flyingpenghao@gmail.com>
Date: Fri, 4 Dec 2026 09:11:19 +0800
X-Gm-Features: Aa3M54oHKQAId70thIXO3mbhY5_krtdmHd47Sb6T2g5mW2PP08GXwAyIB90NL7c
Message-ID: <CAPm50aK9vG0dzsn4J-LeC5BFt2d5R_Yy=wnwgnwZqpTUaa2ckA@mail.gmail.com>
Subject: Re: [PATCH] bpf: Mix the seed into 8-byte resizable hashtab keys
 before folding
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>, andrii@kernel.org, bpf@vger.kernel.org, 
	yatsenko@meta.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: base64

T24gVGh1LCBEZWMgMywgMjAyNiBhdCAxMjowM+KAr1BNIEFsZXhlaSBTdGFyb3ZvaXRvdg0KPGFs
ZXhlaS5zdGFyb3ZvaXRvdkBnbWFpbC5jb20+IHdyb3RlOg0KPg0KPiBPbiBUdWUsIERlYyAwMSwg
MjAyNiBhdCAxMDoyOSBQTSBNeWt5dGEgWWF0c2Vua28gPG15a3l0YS55YXRzZW5rbzVAZ21haWwu
Y29tPiB3cm90ZToNCj4gPiBNeSByZXN1bHRzOiBqaGFzaF8yd29yZHMoKSBtYWtlcyBsb29rdXBz
IHdpdGggOC1ieXRlIGtleXMgc2xvd2VyOg0KPiA+ICAtMzUlIGF0IDFLIGFuZCAtNzQlIHRvIC03
NyUgYXQgMU0uDQo+DQo+IFRoYXQgbG9va3MgbGlrZSB0aGUgZGVmYXVsdCBrZXlzIG9mIHRoZSBi
ZW5jaCwga2V5WzBdID0gaSArIDEuDQo+IE9uIHJhbmRvbSBrZXlzIEhhbyBzZWVzIC0xMCUgdG8g
LTIyJS4gSXQncyBzdGlsbCBhIGxvdCBmb3IgdGhpcyBwYXRoLg0KPg0KPiA+IFdlIGNhbiB1c2Ug
YW5vdGhlciBzaW1wbGUgaGFzaCBmdW5jdGlvbiB0byBwcm90ZWN0IGZyb20gZXF1YWwgaGFsdmVz
DQo+ID4gaGFzaGluZyB0byBzYW1lIHZhbHVlcywgZm9yIGV4YW1wbGU6DQo+ID4NCj4gPiBzdGF0
aWMgX19hbHdheXNfaW5saW5lIHUzMiByaHRhYl9oYXNoZm5fbG9uZyhjb25zdCB2b2lkICpkYXRh
LCB1MzIgbGVuLCB1MzIgc2VlZCkNCj4gPiB7DQo+ID4gICAgICAgdTY0IHggPSAqKGNvbnN0IHVu
c2lnbmVkIGxvbmcgKilkYXRhIF4gc2VlZDsNCj4gPg0KPiA+ICAgICAgIHJldHVybiAoeCBeICh4
ID4+IDMzKSkgKiBHT0xERU5fUkFUSU9fNjQgPj4gMzI7DQo+ID4gfQ0KPg0KPiBNYWtlcyBzZW5z
ZSB0byBtZS4NCj4gSXQgZml4ZXMgcG9pbnRlciBrZXlzIHRvby4gVG9kYXkgNjQgYnl0ZSBhbGln
bmVkIHBvaW50ZXJzIGZyb20gb25lIDRHDQo+IHJhbmdlIHVzZSBvbmUgYnVja2V0IG91dCBvZiA2
NC4gVGhleSBoaXQgdGhlIHNhbWUgLUVCVVNZLg0KPg0KPiA+IE9mIGNvdXJzZSBpdCBkb2VzIG5v
dCBwcm90ZWN0IGZyb20gbWFsaWNpb3VzIHVzZXMuDQo+DQo+IFRoYXQncyBvay4NCj4NCj4gSGFv
LA0KPiBwbHMgcmVzcGluIHdpdGggdGhpcyBmdW5jdGlvbiBhbmQgYWRkIGl0cyBzZXEgYW5kIHJh
bmQgbnVtYmVycy4NCj4NCiAg4pSM4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSAIOKUrOKUgOKU
gOKUgOKUgCDilKzilIDilIDilIDilIDilIAgIOKUgOKUrOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKU
gOKUkA0KICDilIIga2V5cyBtYXggbnIgICDilIIgZm9sZC4gICAgIOKUgiBnciAobmV3KSAgIOKU
giBnciB2cyBmb2xkICAgICDilIINCiAg4pSc4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSAICDilLzi
lIDilIDilIDilIDilIDilLzilIDilIDilIDilIDilIDilIDilIDilLzilIDilIDilIDilIDilIDi
lIDilIDilIDilKQNCiAg4pSCIHNlcSAxSyA3NTAgICAgIOKUgiAxMDMuNyAgIOKUgiA4NS41ICAg
ICAgICAg4pSCIOKIkjE3LjUlICAgICAgIOKUgg0KICDilJzilIDilIDilIDilIDilIDilIDilIDi
lIAgIOKUvOKUgOKUgOKUgOKUgOKUgOKUvOKUgOKUgOKUgOKUgOKUgOKUgOKUvOKUgOKUgOKUgOKU
gOKUgOKUgOKUgCDilIDilKQNCiAg4pSCIHNlcSAxSyAxSyAgICAg4pSCIDk1LjAgICAgIOKUgiA4
MS4yICAgICAgICAg4pSCIOKIkjE0LjUlICAgICAgIOKUgg0KICDilJzilIDilIDilIDilIDilIDi
lIDilIDilIAg4pS84pSA4pSA4pSA4pSA4pSA4pS84pSA4pSA4pSA4pSA4pSA4pSA4pS84pSA4pSA
4pSA4pSA4pSA4pSA4pSA4pSAIOKUpA0KICDilIIgc2VxIDFNIDc1MEvilIIgODIuNCAgICDilIIg
MjAuMSAgICAgICAgIOKUgiDiiJI3NS43JSAgICAgICAg4pSCDQogIOKUnOKUgOKUgOKUgOKUgOKU
gOKUgOKUgOKUgCDilLzilIDilIDilIDilIDilIDilLzilIDilIDilIDilIDilIDilIDilLzilIDi
lIDilIDilIDilIDilIDilIDilIDilIDilKQNCiAg4pSCIHNlcSAxTSAxTSAgICDilIIgNzkuMSAg
IOKUgiAxOC4yICAgICAgICAg4pSCIOKIkjc3LjAlICAgICAgICDilIINCiAg4pSc4pSA4pSA4pSA
4pSA4pSA4pSA4pSA4pSA4pSA4pS84pSA4pSA4pSA4pSA4pS84pSA4pSA4pSA4pSA4pSA4pSA4pS8
4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSkDQogIOKUgiByYW5kIDFLIDc1MCAg4pSCIDUz
LjYgICDilIIgNDcuOCAgICAgICAgIOKUgiDiiJIxMC44JSAgICAgICAg4pSCDQogIOKUnOKUgOKU
gOKUgOKUgOKUgOKUgOKUgOKUgOKUvOKUgOKUgOKUgOKUgOKUgOKUvOKUgOKUgOKUgOKUgOKUgOKU
gOKUvOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUpA0KICDilIIgcmFuZCAxSyAxSyAgIOKU
giA2MS42ICAgIOKUgiA1My41ICAgICAgICAg4pSCIOKIkjEzLjIlICAgICAgICDilIINCiAg4pSc
4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pS84pSA4pSA4pSA4pSA4pS84pSA4pSA4pSA4pSA
4pSA4pSA4pS84pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSkDQogIOKUgiByYW5kIDFNIDc1
MEsg4pSCIDIwLjIgIOKUgiAxOC43ICAgICAgICAg4pSCIOKIkjcuOCUgICAgICAgICDilIINCiAg
4pSc4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pS84pSA4pSA4pSA4pSA4pS84pSA4pSA4pSA
4pSA4pSA4pSA4pS84pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSA4pSkDQogIOKUgiByYW5kIDFN
IDFNICAg4pSCIDE5LjQgICDilIIgMTguMyAgICAgICAgIOKUgiDiiJI1LjMlICAgICAgICAg4pSC
DQogIOKUlOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUtOKUgOKUgOKUgOKUgOKUtOKUgOKU
gOKUgOKUgOKUgOKUgOKUtOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgOKUgA0KPiBwdy1ib3Q6IGNy
DQo=
