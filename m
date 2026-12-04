Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796356590;
	b=eEXAyIIiTyWo1T4+XL7OMkECFxRH1C4YmE/XsUyqx8iPhx4lo1I0Pxd4JRQsFLNX598U
	 I22KIkFb+ZA1O0vSNT3FrRz6Yh4dWH+SEsffUsMv11vobvVPq2BHkjDRiIPuxjUIL3PIV
	 LC9tlokAg4bzYe+cASOcrtwRHysU9h9wtl4H3bm/kqu3T5ztoxzPBBsE373Nxox+NUYBD
	 WB6Ix6n5K2tFqhnMe0D5YzbhnPz2IxPbPCj6txIi2RssnSjRiKWFJ4ej0xWkCV+4u5eLt
	 jiIKBJhqUk7Y4A5VYZkpxyE1AHIc5+MqP3z5VGMj7XyUd7wg7ApqiH1RXLzaiTbeN7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796356590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=wJ0S9du2GbeyTF5ZpuYCoY/cWZqO7dhUKFa1SRp9UAY=;
	b=QplC7BQUAlCrvRKfPmaM9EOG2ASOIEHjfygwJSPJmr/ET5mvxQspFlDB2xpQsRGqWHlo
	 2N+fQSEo+MGMlU0570ZhrOJIYh78tjTv2/UwhPpuIsTf0LKamZtrCrigcpSo/lRrIIN43
	 H5IOEvNdI6vpuveflIOb2su7inW4JL2J8eAf2GszB/fj2hW4QdpASw1lNzpv432Xv0YUR
	 IRVjZs5ewfkPcqINJiZ10j5vzZfI30QUjBew/m7OfHiCRnCikgREQsjExokQ5AVdHwfSM
	 o4UvjXkpGSrdqZfdh7Ugm+n7uveJRgaJgE51ijapAnofXIbczXLzSIkUAUd4dfTUaOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=clBadmfS;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4421C606A32C
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 03:56:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4421C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=clBadmfS
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso268089a91.3
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 19:56:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796356589; x=1796961389; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wJ0S9du2GbeyTF5ZpuYCoY/cWZqO7dhUKFa1SRp9UAY=;
        b=clBadmfSl6YdilsjWvqslCmNwjTiCsJ2gkQXUHjofclV7KpFf5aiqzinBafzCcXlbo
         paseLb86m4YwzyAdkX2pZcFHFHDfCyefCyRR9amP08yx0NXIT3MiEIEC8hmv+pxyecjL
         lKvhJN4uJwj9ebf+wMM8Efpt8VWjTGyBP/j1tWVId64y9igI5AeFhuLYkywXJHpi25KJ
         os0H7aHQ2IcIyzPjn2sBN3OvLzxg2Lz5xPmvui6WJqf9o7Dh7h9VZMpRUeuoihz98l/w
         uDPL13vN8+QBiKWZJUhdLnAmOtFGaaLh9AbUHeN0Ma0uzN95lpyMqF+5cruXSZ6bjTeS
         /D3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796356589; x=1796961389;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wJ0S9du2GbeyTF5ZpuYCoY/cWZqO7dhUKFa1SRp9UAY=;
        b=OL3dSMN2hmO6gZpomCuTcRiXR7IQwPChGnRYRWSICwGQCf3sqnSrOI3VUlzHO06kAe
         wCHC9N4v3aVtna9XfoG7u58OH6ZCrvjz8M42QNjkYgGAsDGc3ums4MM5WCGUaw6WXCQa
         Ch473ex7+J2Hh1qkr66H1jymKqHHfLZAduz+B5+t7mX1wHKI8dJTZQagJLgUfIdk8QhA
         s7UqETUmzKQNoWw4Sq0HKzeggJrwTH6Phh4mbZmugE/Zy6O7N8NJJGXPFbhGK3OW3ISS
         uMZlzkJiLQokpVMtN1+kPiJzzF/WXlcoYD1wK3fkSMNrW0v5RAuCaBoH1wJXAVNl9OjM
         wEWQ==
X-Forwarded-Encrypted: i=1; AL+hErESxyzLUZIAxbMgItmltnxQb9e8OUaub92M1zqfspkjqgnMIwjiCDk6Un/tJoihxIfqfiI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8zrFeSvPw6WTXmMvf69GadYNHtTJsRa5YfwlGtEZqXymscYL1t
	CGhxep2+iqT6iXD8OCKmwZFvaG6DUvM6WBBJtRoB+YR0VrFy/BrPUCB1
X-Gm-Gg: AZFdTZcKGXuBBOJUcN0JciD+feCMT5bW8erduP1F7DqDiKXp/YPZpTffUpCXHx7zdkm
	RFbfblaYOOYN+bXRnv4kQUiWK62BIxgs0Ct3MDc5rhS1eUhYBhUp3SWpW7H6E5SBTbBvN9GDN9l
	ywj8MA8Up7oB6rDeWCs4ydby4WIs3Ia27Jm+Hm74UAg59lOqECL2QwVcv7Rw2l1RKfnNDvqIjqw
	V9AkQuKO9MSy+XmjHhYSIwSZKhLCmPoKztR99OjCfNkJEOwpSyUcdSwk8iHsIQTqlNCbbSq2IGc
	mwNkiexnxvaPbf35WnfN1ucdiXwMvqxXzuvu6UDdomDmnDHAVoHAmNj8e4/Uf2d6yY6Rzhah76r
	IlgrqZ03bVI+0+pflqgZ2Ei8YyMJNIyGpQPrdRlo6cOb9R6pze0AG4Tzx8KUFK3cjblHsrl092r
	f6e+LcJVF27NW0ZXUzvoQrgdAx+CbiM6z1U2fUqXCbwcibj1+iloGVc8kLn1pg/9OOdGGnN1uq6
	IwM/tUaJZOGNNMiNxJ5tDmQZ7xiWbRAkN7RJDc5cXLrD8tLRLTpu014lEwnvsoRXURgo/GDIuMb
	tOqr2fEfSTkCVOLE6op19USdm/xDNH7lTVsoiRnZa348Ac3FC8noZTj18O6mOn9A3LNhLQ1GdjI
	qfLcR4UTILqqKaGNyiQd8SdXFpIOvPGxW/As=
X-Received: by 2002:a17:90b:2647:b0:3b4:d00b:d0b3 with SMTP id 98e67ed59e1d1-3b5e06ddcd8mr552095a91.51.1796356589297;
        Thu, 03 Dec 2026 19:56:29 -0800 (PST)
Received: from localhost ([153.61.198.248])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de13a72732sm614070b3a.57.2026.12.03.19.56.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 19:56:28 -0800 (PST)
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
Date: Fri, 04 Dec 2026 03:56:28 +0000
Message-Id: <DNBN9K27PMWZ.9QKBB7PQ9HXY@gmail.com>
Cc: <linux-kernel@vger.kernel.org>, "Andrii Nakryiko" <andrii@kernel.org>,
 "Daniel Borkmann" <daniel@iogearbox.net>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Song Liu" <song@kernel.org>,
 "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "John Fastabend" <john.fastabend@gmail.com>, <bpf@vger.kernel.org>
Subject: Re: [PATCH] bpf: ringbuf: add wakeup coalescing
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>
X-Mailer: aerc 0.20.1-357-ga8fcb8d99360
References: <5663e1035f52f0b358710721c1c77e5c73552a2e.1796135892.git.mst@redhat.com> <DN9T701R1EG3.2P5CO3XIJLEQ5@gmail.com> <20261201192254-mutt-send-email-mst@kernel.org> <DN9U4ZGYM9RU.1E1JG2E31R76O@gmail.com> <20261201195613-mutt-send-email-mst@kernel.org> <DN9UONU9XA39.1482A0DDDYWDR@gmail.com> <20261202020853-mutt-send-email-mst@kernel.org> <DNASS50ALPB1.1MW0MMZFIKO4L@gmail.com> <20261203014921-mutt-send-email-mst@kernel.org>
In-Reply-To: <20261203014921-mutt-send-email-mst@kernel.org>

On Thu Dec 3, 2026 at 7:00 AM UTC, Michael S. Tsirkin wrote:
>
> I think I will just have to carry an out of tree patch for now.  It's a
> bit of a hassle but hey.

With that attitude don't bother sending any more bpf patches.

