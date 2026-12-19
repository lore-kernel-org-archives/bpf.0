Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797699130;
	b=TU+FdykFK4U48tSCMsdYTTvOLQPvDqp+ph34T1E/JtVX/oD1HxWuaCbInFiftMugguQ/
	 ElTzmQdAf1rZQa4Bgito8yL9S0P9Jn+PSo5uH6LvVAw04AeLQ6fxy123fwzkp2hY/MRA4
	 znZ9B5avIaPNiu61/od6YvxXZrJU+RlNodA/vuYoH/oU2eeJK88gERnqUfQcSe8ZyW6Ex
	 ypAtJzFwnHB9Ofca35zNAdzXoA3WLyIfG9CGBGM7gWSfoEsEcU2VDRPKPcRNSnNmzOiri
	 gC9Ard1hJ15NXTDd57StrJkcWNCA8OZ3/kDu0J4Rm085L6fAGd/LTc9dlFMzFVs8urw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797699130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:Date:
	 Message-Id:Cc:Subject:From:To:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=BDjqzLq8fKnEU600dtQv/KhyLZ7zam+wLYAmAcfkpTk=;
	b=Et62reouE1gxId9s0n19Kv9hNjjc+WgBQx85F7ad8ixPrsQkaV4cQK5oKXWnY5U0xD19
	 8pztKjLdwlTyJ99O7SuLJ6kaG7lvujW2a315mXS0HJ8PR2N3eJxjyFksVdOIBD2aW7QFo
	 0b1pRtA0ClgjPply6aQEygf4HnpbfFtgbWxObiGRGCb/5JP9dAzFu57qlL/Lgth40yzvb
	 j64ADQYSI3E4CYjnFoa6Sa1oK3GTUphVESCKLXS/MGFUfSX5IPOh4qr6/0+iwI2SOqhoq
	 mI4uo4f0MqIMuXw1mXoQcn4NuEqkwmprOWwjEEqL/2wyeVzYvGMpRJLMx9DK0xIVBLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DKjYJ8Dp;
	arc=none smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC446606A332
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 16:52:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC446606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DKjYJ8Dp
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5f1c92fbfc8so902176e0c.0
        for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 08:52:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797699129; x=1798303929; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BDjqzLq8fKnEU600dtQv/KhyLZ7zam+wLYAmAcfkpTk=;
        b=DKjYJ8DpuccPCfXXgcobaHngKwzXyx/NvtVKzh78Z7c/Vyy3w093Bf727OMaS1FFb1
         mrYpzSafpv/gKPt7wYsanhS8Yo2EdkoM1bq0NXU691/8SwtRsavkES+Haesv+ZW/q2Tf
         EjewANJJvtcmVnF+lzENTbRQr7J66qj58p0Um2H4OLCal6pUny+/3NNHCdcQyJtoi1uR
         ixBaY2vbO/+34z7wpcypoyPBCNl24hgi0P6zQTG5u60aT/oQxypIpRR/urOML1/5iBsk
         ca8q3g2VXGrCAnCf/xpXQSncYF4Akcwpsppg2dbQtBzIdz6Ruzor+/vTkRgReUxrUPJP
         Pa5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797699129; x=1798303929;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BDjqzLq8fKnEU600dtQv/KhyLZ7zam+wLYAmAcfkpTk=;
        b=X7wibX4phhO9lraPXybauabO+u98iJAvR4lDTCZtaDzGIkmXX4Z0qrAVlvrVPZktSs
         wBlbknvxId13og3u6tki4U63C5/J6Y/g9bV13UU9Ookc1N8xLomo4o8DnTXsW6ObQa60
         NdujUELr66rH2yZdS4HOEDgj/5/TzKlGROk5cISc6SpehPGILOQeyGClcTugKvyEa0h7
         GZyDt/gkwGFHROkPjuW36qcCuLk/1wIRq0L6JMqfsgIQuGcE0a6q65U+I9cf1THooVo8
         avBOL9AbOeCsr+pChxcUXZPeIijp9IRWzshBhnJWovefV601VZAL998v7IpUESEAEddp
         AKkQ==
X-Gm-Message-State: AB4q+uFUsvnfjyHBpK427RqnJ90cOEnW2JaAL7tFj6TxytWGXYS4+bFq
	oTN9/Zw14IalFKqAx5BQhfG1to/BrqO/fKmGOUNLnZeOPfXO2dO/L8jb0F5C7A==
X-Gm-Gg: AZFdTZfL5CTAYWqGUXS4hOtiyTUADtfGxRU+R/31XXbt/ZvDKLGcnJGaViUxsZzuskk
	RJWSgiHcaEyeVBWVWEsexdkhsBFsoNbIYjei+Zu36qcRhTFdibAD0lcWCPT5x/OYrWr+FwWJzN1
	1BvwDsRKhIhT6mupvne/yQBvCrSSZ5u7Ab4N2XLy7o8Y1IdkwLhG5j8lsqxp0NRohggoRrteadn
	MxYS1h1fo/hI8cw+uxIwNOVrvhtXDkHxD4KY9ixrUC0zBKCbjq6JcK28fq7DhWThMIJGV1HyRVQ
	rpZBpsw7rF7YDZSOpZ3EdsGUtl3712QhuPWsWCbBqboWwu6/wOUjo6fkstgRvzTvyAvuotT3wDJ
	rW6dO0Vopw+PP07i4G8lWlIpfETqKQ6UiIc2W5axpl4Z/sGFLfNEVjdbH7I4iF6+2uBbxml6XI1
	UuvZyOoHmShtSoF4LUx0Y2jrpBmfK4YpmtjlbkWZLp8qu0xQU2OYPTdfgCC8meGcpCvHmf/mUa5
	n/VzOAAFPkSNt8juziLAJtSmpMFp3N3U4P4RN6ImtAOy6DYzdPkWi3jSNM87YDfHHxHKaOXHewk
	qbyB7iK81m9x8GNBeERaHAJz1gm0e+ik5JNmffAoswn+A1ebMD+rvCGvLW3ZC6nSIrRCRm4kryg
	beE0yvQGRJW8Zs8OV8f9TZbPhgbPUUnjqejwu8z0wIb+8S6AZwca7p98=
X-Received: by 2002:a05:6122:1054:b0:5f0:416c:5bf2 with SMTP id 71dfb90a1353d-5f1d4ba71acmr579759e0c.13.1797699128592;
        Sat, 19 Dec 2026 08:52:08 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d9014eb3sm530157e0c.6.2026.12.19.08.52.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:52:07 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sat, 19 Dec 2026 08:52:05 -0800
Message-Id: <DNOV5LDHHUQC.1ZI8OSY3U6YKK@gmail.com>
Cc: <bpf@vger.kernel.org>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Song
 Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri
 Olsa" <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "John Fastabend"
 <john.fastabend@gmail.com>, "Maciej Fijalkowski"
 <maciej.fijalkowski@intel.com>, "James E.J. Bottomley"
 <James.Bottomley@HansenPartnership.com>, <linux-parisc@vger.kernel.org>,
 "Langston Barrett" <langston.barrett@gmail.com>
Subject: Re: [PATCH bpf-next v7 1/2] bpf: Size the tail call frame when
 selecting the runtime
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Helge Deller" <deller@gmx.de>, <langston@galois.com>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>
In-Reply-To: <0bc95cb4-3894-439f-a03a-e5363a9173eb@gmx.de>
References: <20261218212936.2353958-1-langston@galois.com> <20261218212936.2353958-2-langston@galois.com> <DNOFXE88JYT1.3JP5J0402DNCL@gmail.com> <6dc20064-e5df-451b-9b28-44ac9dbeacea@gmx.de> <DNOUCWVHB52M.320X6PB6RACIG@gmail.com> <0bc95cb4-3894-439f-a03a-e5363a9173eb@gmx.de>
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

On Sat, Dec 19, 2026 at 08:19 AM Helge Deller <deller@gmx.de> wrote:
>>> In this case, I'm really happy to give feedback or do testing if necessary.
>>> All I need is how or what I should test.
>>> On the first sight, Barrets's patch itself could be OK.
>>
>> you did zero testing on the patch and insist on people to take your AI slop?
>> Don't send any more bpf patches then. They will be auto rejected.
>
> Huh? I did not send any patch.
> Can you please read again what I wrote?

Sorry. I confused you with the author. Apologies.
