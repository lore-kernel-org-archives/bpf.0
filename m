Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796094782;
	b=aQQJf7FhCuMspqBBZRbulSWmWwYhq+wasok2DCVqS/fO4Zb4qLUzff6WTULaVOzcfHuK
	 Oo/6de3XTsinRSFLggbRf+IZcmoqi6ObemtZmAvkAw66KaXGubiA2nbNrTyYjjnszBSWQ
	 +BRlMjZteL4VPJJhd3UoGTbocSSGiUwv3ARrglCHb1hePyz/8BwRA38sTTOXw4NpZeO8z
	 dRm/vc/LOSxH8sL0URz33wgauNA+Q12TQP+DOrXWOecHQeOwqRV5a1g4PJ4h/ubFdqo4w
	 eZdhjDoXCPqWmpwwVOFjoWPpR3PyJZuQx592ZoB0FF10ZqPD3ydI+/hMWEpFY1d8W7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796094782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:From:To:Cc:Subject:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=0dAJqg+WB8c3Blf75LeOmuahjd8CX1+1647P4lDaJzQ=;
	b=A71Wv55NZJKF2hmsyxleErSAq3NR4JdAWFKZy1aNZnKrhoBqb/XYeAKqkztabqU7Kek4
	 3VggRrcCgpjTpqaZvw9rzPddk5rWgyZOx9dbOlH9+10EfNmlZZJvsy1Xh6L3WwaOSzniy
	 EaxfSfrzTzfrVzGE2107avnkqI/aVCgiTpizEoEcP0R7OKGOR5d81zMzx9qzPFBjGZB+O
	 DDRdvCh3KRjyfpMqwc1jcayeHYWw5AdoEZnbX90EaI5WIE4T4RE5m9xcmSowEVFU+ig4g
	 H+3R4Vq7GOpl1RluHTqJoMoNDJFcizB4dD3DfciuCs9sLsNv+AVOTxgS0jwnKt2KDjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vAjZl9Vj;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D59CB606A338
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 03:13:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D59CB606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vAjZl9Vj
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8a07078200fso5924892b3a.2
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 19:13:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796094781; x=1796699581; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0dAJqg+WB8c3Blf75LeOmuahjd8CX1+1647P4lDaJzQ=;
        b=vAjZl9VjdSfSDxjeW8zgHtnkZcTiM6jrIGxMui6W/NR58ErYb1SvCTY8XvL5R1zfWD
         ZjO3tQXfvLPXqMKn0tsrly63CVOyWMcHYBrlRWqo3LsOMWQTFw9yGkegQnL2k4ZLR6zy
         fAY1LYcrzvFp/tzUMTxwyDv61tJgPoiMGV1v/gKoH7rUIehD8GP9UUj7wKIwVKSXKYGQ
         tu4+QNQ6h97cciVi8LW3zpY5QmR0H7sDORC2DnBJspf9elM9xXh7UrAtuKa87PYvS5q4
         raTjnExj0fJ76KjSa/DU3PX528vhLMTOHoKRNkgPt5Y7+igRrLsam9nTzgDcL6RYKehE
         ToEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796094781; x=1796699581;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0dAJqg+WB8c3Blf75LeOmuahjd8CX1+1647P4lDaJzQ=;
        b=B0/9Tvu8zpSbC31uMycVTOejCBuD++WxoY/pelL0+PhRh7xuE0991Duq7/31w0D7xS
         6ONUFCQlHz5kL0xCz7dSE50XML8DxuOjuCnTsHS/G+xPiUGqkAVDAolCNFYkF9M4j/4M
         rgglgwOxsZoF8m5ut4w3rFrHZgqaSi+cJ+AMKPepDpAuxafr8fkMjyR0rhYXOf8nib9b
         k9D2UfWutIqigEEMIvGUa0wp2eXmrim2bTecBbHPo3LsfJxE1RNFvwCOZoh921LBaWOW
         WCySpLB6sD6ojQ3Y7u9a06+xAgxS45DXYitp9STaCMRZIgZVPOItoDw2N/+KTs90O/gW
         wfhQ==
X-Forwarded-Encrypted: i=1; AL+hErFQQSIxCtot9/23IT6OiwOiDrPBssDU9LNFLgWi+iZNRvk4zX6B04dYBc6otp8hgQ13MPM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/YEppKPBIEjXaFFEMCblsXt/DKXLU0h/ZWMlQbYuH4tfyft3s/
	51y+aS2xJFo56RBi6+XkJtEOnM7M46WefA/SzPMzc28x5p8Xsh8PPQjc
X-Gm-Gg: AZFdTZe3nyiVNaQ3X3+TmqmMSSb1lJpCuXUBFLmHUsVdD/S3zDF/D7346YBzzAlnBOX
	WJ4i/8ET8+Sr74J7XpoeBp2vjxQJywKVyQNx0tQZvAChYn2ce2jbuXILlJGxsbylSotsOYGBPle
	3siGQW+E8ApYTBqDPzKsrdrMyuMN8BhzJfAY+0Fbm8CtoUezT88bvuU3JM2zJTkvzZAEJJZ+LzU
	hK8tWFPLyV4GdVlGLNlS+93GUpCEEWBuEX0FFiUXscmrqIoAl0+1bPHrVoS/STYE2pSxlEf1NEG
	PPRiQKRrsggo1QItfeAt9WHAJzROSxMCdCiTWIMj/BVk4veRY2b6bykeQVm3dnA9hbKf6/TJQ0H
	bH6fGFHQzY/53oeEaeMz94w0hSWE37tn8UBKOCQpXXyZD1JKRSv0HB5dlZKutysF9v3F+hC/H+c
	KMiBHdFZYVlKp7jPot2cP0bufibWfy80+HpFaAgNro8tZgp/SW+6dqDmwRB1nH07bBoxAYAevBc
	FwnYCyg5NBqvxJb5x+cdQ15E4RS8TIGoUb31C3a8MEYKH/dCEOopotAQ94cX4rssRBoD7AsG+V+
	bP839rWybyz38fqEdiYW8OazXMKk7+7MkKXqkhHJYWkjYTpZU/3fveryu7jpe5WnjAAmD7RSUWd
	kGRdeBJ8ZUFCtqQ5vMZQXB9jdYTamoXtYGdRZZU5CQXahP3D2SIDdFAdK
X-Received: by 2002:a05:6a20:c915:b0:3cd:7ba2:e669 with SMTP id adf61e73a8af0-4014a276b5bmr37000075637.10.1796094781014;
        Mon, 30 Nov 2026 19:13:01 -0800 (PST)
Received: from localhost ([153.61.198.254])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde9bb05981sm13384929a12.26.2026.11.30.19.13.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 19:13:00 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 03:13:00 +0000
Message-Id: <DN92GN5BC8QR.24JHOM6ZS3X8N@gmail.com>
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Ramin Moussavi" <ramin.moussavi@yacoub.de>, "Russell King"
 <linux@armlinux.org.uk>, "Puranjay Mohan" <puranjay@kernel.org>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Richard Cochran" <richardcochran@gmail.com>,
 "David S. Miller" <davem@davemloft.net>, "Nicolas Schichan"
 <nschichan@freebox.fr>, <bpf@vger.kernel.org>, <netdev@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf-next v3] bpf, arm32: build constants inline instead
 of using a literal pool
In-Reply-To: <20261130201337.3299286-1-ramin.moussavi@yacoub.de>
References: <DN850V177P5S.2F41971NJXQTD@gmail.com> <20261130201337.3299286-1-ramin.moussavi@yacoub.de>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Nov 30, 2026 at 12:13 PM Ramin Moussavi <ramin.moussavi@yacoub.de> wrote:
> It is also not limited to v5 and v6 silicon.  __LINUX_ARM_ARCH__ is 6 on
> any kernel built for v6 and v7 together, which imx_v6_v7_defconfig and
> omap2plus_defconfig both do, so current i.MX6 hardware takes this path
> as well.

hmm.
No arm defconfig sets BPF_JIT, and nothing selects it on arm.
i.MX6 takes this path only with ARCH_MULTI_V6=y and BPF_JIT=y.
multi_v7_defconfig supports i.MX6 too. It gets 7, which means MOVW/MOVT.

> Neither this patch nor the follow-up series started in qemu - both came
> out of product kernels running on real hardware.  What I verified under
> qemu is the version rewritten for bpf-next, because that is where I can
> run the whole test_bpf suite across several configurations and compare
> the emitted code.

bpf-next doesn't have test_bpf since October. See
commit 4532e525b286 ("selftests/bpf: Remove the old test_bpf module").
I doubt your claims.

