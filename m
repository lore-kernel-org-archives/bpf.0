Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797110613;
	b=JP188Fush5zk5XSMME+GdBlQInNWdy6EtifRD8B2CdHVhLV3WYqHRUhB/vucjjz0m4+e
	 OG77B/sGsWwCzsoBPZ83RL9tYDb0lYbz5BzDRowDdHusiiWWJo/0yBkhzTzh6oO2MPK2t
	 eBIvrsbNWVVbYQ/6euI6SYx6QroNwcJ8yU0lqoT9+D6KOOLAFMCsVYJHoyc8gh4g0oNMP
	 751Dz4OyfRSass3QuEpLBztq2EyQ+yNa6/4CMo/2uFDli8pSAttHQCdG/ZTo8Izn1LiZe
	 O7+hVtUhCaAeDKKEebTIG5/C6J+8QTmfsDyzygHpOq/dMDF4pyNKjcT/f09nrbak6yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797110613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=ciVoyslhY+iQD8yvhT7kwENTOyZMbxfmddKrvIVS47k=;
	b=AfYROEvSI1KtfxXioTAKzrBpx6+OsfTH41z17LzVZaw3x+qMCFqtatKeiFw+PZ42DJqn
	 SV/0vYB7v7+t0dtt7ocTk28eKcnopNFVVNlaGrBr4O0cKaplS/jz9IRUqBRj16Sfq0+HK
	 dTKFNFOI0kxYbvxbMsD594LmjOs2xuQ9xhay8+PWxErdAIio3tHWgtZ2kIAr/5ovmUazY
	 jiQ0YR3fN0ECbI+3fACMWlsrZdvFgmErGnVxJsfjPZDceXC+VGhz+Gfbgc8SfldUT/DsL
	 dVsQulYYBX3/z/9FnGx9wrxGw9WQ/BR6K7qLFarCvuzGGvxrr2k+yt7KIbH1XnizoKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rCiqNyXe;
	arc=none smtp.remote-ip=209.85.221.182
Received: from mail-vk1-f182.google.com (mail-vk1-f182.google.com [209.85.221.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01031606A31D
	for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 21:23:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01031606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rCiqNyXe
Received: by mail-vk1-f182.google.com with SMTP id 71dfb90a1353d-5f0339ec561so607218e0c.3
        for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 13:23:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797110612; x=1797715412; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ciVoyslhY+iQD8yvhT7kwENTOyZMbxfmddKrvIVS47k=;
        b=rCiqNyXeMP7O1Wl8czVVIoKvTFQWAgMTCYnuEJqWpoOpRMlaXC6+PsPVuMxYq05jF0
         BByp7BLTUg0OqcLFL0FmR1ttOd5TPF1B3y1/2jnROAtSqz+eq8dBDPjMu5g0P8v5n239
         7l2tBSyE1SFiXbkGv7BcqAK68HFfUspZwAsSm16/7bvCMXed0yoUnUETSShNVA3di6kk
         olA6HvLOzXw9Pd676Kz1mtIwvVpWCbsi2jhnlvBNWJgfKg4Xr/MD73rDMZqEro2LmvSc
         Ml+hH2u1alACChB7q5D9CvM9q9UDg+VOJbAoj4JezRe+lgC7cX8e/M360ORrhH8LZJhx
         0+kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797110612; x=1797715412;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ciVoyslhY+iQD8yvhT7kwENTOyZMbxfmddKrvIVS47k=;
        b=sbqS6sio85UMMynPTlI8lCDR/WpzKIJrUwHuUBu8WiKcYg/7xPZ/kv2M4sSC1n+Z3k
         fZ7dpP9fumSZol/8cuCI1dSpWZo6hUJPVX4yY6VCG6/sQ88gnkc07dFStDDHBWvjtjRM
         lIDuPmsGLY5gHO1RcdFMiiTJesagMFUNqW1vSrWSEbX1tGm18BSg+IrSDufz4Ir8rpkb
         ezHXFLYbPhhGNIbJxuU2P1FVIL8h7QG/qJkrAuxz5d9Lb5E/xQOJqQXke/4eqbH7owTM
         sZl2RFRDMPrbLiZfPbm9nHQGltFeNxtCZpIOcbmm9ME96WVurRXPHS8xiDpGmjniNP9U
         MDPA==
X-Forwarded-Encrypted: i=1; AL+hErESWFIgQ4QX0KJDessKUukbVZ/hILBauwiyP+aGWtEaPrT0KK4X49PM/EY+UzkH3sye9hI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIwApUsWv3yWg4NuGeh7cyaPAw7Ezh/oRmkNxOVk1ySURXeD31
	qpTMNNSt/hFqJEkqJZ7gwBlEj47TjlBSv2a1PTJ9cL6z6P4M0fYznuLC
X-Gm-Gg: AZFdTZc7YgVweLs/1v05Smi2pb5CCXhhZrrZJGC1p16ME0qThTdIGkeDbrmuKhT8wQt
	6HMvRDaFFSBrSu19w2Vc+b1W2HVqtmu6o2EtkNjyyKx8SN3Pd72ls/Qya2c7H4PBhBgZYMmEm+H
	dEL2k3kezyib4eCto6x4lvuNyGjBYyCdy62U63V4F4ToJdSt4QkPBe9YjkD0wJGai5z7NTXIDbw
	9za+eW3x9nRuzSIIUy73B/0pS8g4khGx5QzXXte1Kq46qhEygqqZiq5ZsGZWbexLCpS7G4pCYGH
	b3AVX7GZ0Cgx/wNQrjNNDSXCpfGQ6lsciPEQ/U8lPJKSCO0FVy24SesmI+7iIi6LRmNSpDw8Q3w
	n2Yar8K6YQNV8xrn9Sb0ruRjEZtBiwPTkJqC/Bf5/vFZG9so/ayhbn1CeZ2ZVwYFNFhMBL0i5Fm
	E54jocB36sphUbFxu7x+4IvlFtWc1bLhzulyPC8trqLJkkCEUPLtPWbeH3rPhS4DX38Yny9WaPu
	0jyMPnFFbk68x9MqjYb9JzUSs9IJ6ftZO9WTDM/8Tq983nDq5U9DZZgVLZ+5WFnUHI9ySIuWDD2
	I1wTyXW6Fx0hKsHWa9lRTBdCTytNRAOlO9RIXhakq85FmX290J/ojN6QwIwkLRgdNPrmBoK3K1c
	aZ7LAdr7sTmysFsi+/t8hBIIeZea+BINWjw==
X-Received: by 2002:a05:6122:3d13:b0:5ea:db3c:4a3f with SMTP id 71dfb90a1353d-5f17ea2cbe5mr2050931e0c.2.1797110610735;
        Sat, 12 Dec 2026 13:23:30 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f17df326eesm841556e0c.4.2026.12.12.13.23.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 13:23:29 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 12 Dec 2026 13:23:25 -0800
Message-Id: <DNJ2JIZMMP5E.1HS37R8WKPWRD@gmail.com>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Jakub Kicinski"
 <kuba@kernel.org>, "Jesper Dangaard Brouer" <hawk@kernel.org>, "Stanislav
 Fomichev" <sdf@fomichev.me>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>,
 "Mykola Lysenko" <mykolal@meta.com>, "Willem de Bruijn"
 <willemb@google.com>, "Paolo Abeni" <pabeni@redhat.com>,
 <netdev@vger.kernel.org>
Subject: Re: [PATCH bpf-next 02/15] net: track XDP activity through the
 installed program
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Nikolay Aleksandrov" <razor@blackwall.org>, <bpf@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <20261211123044.4037985-1-razor@blackwall.org>
 <20261211123044.4037985-3-razor@blackwall.org>
 <DNI7Q9JEWZ0N.2N99E4SQKRC0C@gmail.com>
 <d531f323-f2b3-4f7a-8fc8-579b433bb745@blackwall.org>
 <ae4fe65c-5c7f-4165-934a-93243ed16d7b@blackwall.org>
 <DNIXKCSQJXEM.289WHLVGSEZWD@gmail.com>
 <37fb0dbb-a3f3-48d5-94fe-3359ab88acbf@blackwall.org>
In-Reply-To: <37fb0dbb-a3f3-48d5-94fe-3359ab88acbf@blackwall.org>

On Sat Dec 12, 2026 at 12:53 PM PST, Nikolay Aleksandrov wrote:
> On 12/12/2026 19:29, Alexei Starovoitov wrote:
>> On Sat, Dec 12, 2026 at 05:05 AM Nikolay Aleksandrov <razor@blackwall.or=
g> wrote:
>>> The series conflicts textually with Jakub's XDP propagate changes in ne=
t-next
>>> (63e4bfec2cd7, 390095fe5405, f564749b3b26), 1 hunk in net/core/dev.c.
>>> bpf-next will only see those commits after 7.5-rc1. I can rebase after =
rc1, or
>>> the conflict can be resolved at merge time (to resolve: take net-next's=
 side
>>> and replace the static dev_xdp_install signature after dev_xdp_prog_id =
with
>>> the 2 line int dev_xdp_validate signature from this set).
>>=20
>> after rc1 would mean that it will go into another merge window.
>
> Right
>
>> Explain the conflict? If it's minor and we get netdev acks,
>> we can carry it in bpf-next and ask Linus to resolve it during merge
>> window.
>
> IMO it's minor and pretty easy to resolve in net/core/dev.c against
> 63e4bfec2cd7 ("net: move dev_xdp_set_link() and dev_xdp_set_prog() up").
> that commit moves the two helpers from just above dev_xdp_install whose
> signature this set changes (it becomes the non-static dev_xdp_validate),
> so the hunks overlap.

Well, can you just move them to a different spot, so they don't overlap?
