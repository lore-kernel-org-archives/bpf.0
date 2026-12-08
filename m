Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755414;
	b=nsrvgxfoTHUjjLQmwZ30yA2I1jVW7LM4QIvFsod2Bb03D/I5xg2V6HVDtZImbNimkhpG
	 QfRVxHBxxGCe220Lz4I+FqGngdOnTnO+5DTGCbB0jNK6I3Jfib5rvsDjO2FX5GTz8WsXQ
	 yHfYG1REH1IKqzZruk9wy33dHykrC3IyG+Irq2n4SsOx7ebX5oFMBzVkX3cnzpgORKYdH
	 RzNCDl5KhsPo5hp9oeAnBpbpNewo70m9awUar+RwhZw7uhbFb3D90HJ5ZOuMKCmt/Cbvk
	 fqAu4KfLdgNMvKPeW3XKTnS5WT1EsajCxoVANSOpgNR1xmshb0g2kRqUjsFOwREJ5Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755414;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:Date:
	 Message-Id:To:Cc:Subject:From:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ikJRS3KDUQF+eJDkMMJjd5uUluIC9CBSckdKdVOsDSY=;
	b=PCtkl67YazpaENFjB73Lw7Lcxf3MJvDmsJDtRcYBmhiLMvyIOzn3bN3qynfInHbrhAHJ
	 NHlVgSS+49VDmAI2sZRObm2ajccG7gEo7EzdVf/eCb8RC3lw+cZ7Gut1/IRzGyeta67YV
	 tL/ONmXoi1i1plk/aq1t7MFhs5z/lmeLZwxSFSz68J1LVQVUmk2N9uh+aCGcbskqAu7to
	 zBhRzd2XWQkpf1ptJkrCCf24JsesBpwsZwTJ2rghHyXFzASNgf/FOrh68i1j83ids6rnp
	 ad+j6Sw0FYUDuSeS8I78c7GGhE+CncXgzE7/7OjLca94mGsjk4eGJIF0nd11Lg6jVNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wGD2U2MW;
	arc=none smtp.remote-ip=209.85.221.174
Received: from mail-vk1-f174.google.com (mail-vk1-f174.google.com [209.85.221.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FAA5606A680
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 18:43:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FAA5606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wGD2U2MW
Received: by mail-vk1-f174.google.com with SMTP id 71dfb90a1353d-5ee36376a0dso82247e0c.0
        for <bpf@vger.kernel.org>; Tue, 08 Dec 2026 10:43:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796755413; x=1797360213; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ikJRS3KDUQF+eJDkMMJjd5uUluIC9CBSckdKdVOsDSY=;
        b=wGD2U2MWj8422+4BhMW0zYVI5g+XR2bj26Imxd+ze8kFaprhy+wTRHitDSffkJPNhF
         ctEzhP9ukJ5v64He+bOQdM2qe+Yk+C5gU5VJagIMC+cxSXSEfSt9NbcTqqiFcEiaSqDq
         ctqN16xuRLK61KBbrXyF7NXf8HTlLwqT4sjDsWjI/IgEsPddjpu8VTzd+qKEbugVez6Y
         8p+hPL3OR/KuMxbRQ18hlHY1mcKDBrSdTwcfuDeqodPKIrYkcnwQUZ3hBIJsHbrKTMee
         YfjGZFs45xmKd8YL1Hsl9/3rt0E5eWFdY2PlCp6YhRpkHL9l1wCtBS7YEG+eW272It+4
         6qag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796755413; x=1797360213;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ikJRS3KDUQF+eJDkMMJjd5uUluIC9CBSckdKdVOsDSY=;
        b=btfvVKGfP/aqlu7iTTWFw3SdddHcPcPX9IkXmNoLZAKNtabPUQHUbQ+F1eDM8DGBTD
         /ClRFu0IGFUL8SJVXx+bnzerPhAgz7ZaLABRYI6fNhUsN9RIpNLmhY5RCZtgt4gi94N5
         hSZhhaRDHD88VBbzRXhKmG2vpLKjyWa8O2OdnG9OC/ZHareRUC+OktvCWCkKJ7/HLeEO
         6iWbA1HhA+h0zzv/pnZzbArdnclUrLU3BpZkHz4VnQPO6/ISMn2HDcQ6vLcubfm53KUm
         3FWSbajyoJtxLItDNPbFsI0JvffEabBL1G2cpClH6YzMWHgZNFRZz2TdydiQtXXaBV9A
         iKYA==
X-Gm-Message-State: AB4q+uG4XTH6FtYp/M0P7mgt2Dk35uImdvb+NWllxIZxbt+pH+xKMAHh
	Ga0bv2R5N0GuJbqlTSIU6shcTPQEq6iBi4MK9H6fOmE84FLGRQDqj8gP
X-Gm-Gg: AZFdTZdnyJzvXDJ5/8b8tjnxWQQL0Lu6pLnmq58Em3k50DdaHwAt8C3pyoBliZzkLdG
	n6O3ROTYGZHa0Bt6nBqsbmuwOiiQLhjX37aKkYBB7Qzq6DjCxrmIlNN/3Jv7BjbTdn6sV5h4XDI
	FK7yAHqnhruJteo8b1Ph+AIYdrbSZSoOC/pPMNYeOGYaeRxTF3WgGLYGI/O+COoCeOkniuDsRvJ
	xKARPRR31beLbO9LLt+u+ew1SMGEpdAX3swtk/r3qMRB64lCuxwdbhxWC7TngQZ8KwlVuMF3e5N
	AeaX6QsZEtF3/KjqfDzni8TLbfznFafixM7b7MUXbE2D3rXy9fKNY39Sftox7au52aqRf+KqCaL
	0MK8qXSixolwsy3Ixf7FhJboCHCRvgvwTjdYTIpXpBn4DPc53oFIocuyEl3WTmz9W4zm7QRybPT
	DY5l95+3KV0FdVYH/4Ui4ZhKChh35y11jypakGyv6x5Tc95c/uE+HeRbKhiNc5gz64iUUaJZlb0
	0SXCrZF7X4QDv/02JweCyKokNVCDVWtaHYJAe0I3MWwfzTJVr9sTFznInHnUR4H/f1K31mGMq5V
	duRE2oAXqRzKND+sIF1vP6r+WfsEQ3YKOnq4JAkbYMs4UTXbjDf31EQB5Q7GXqax7jOdRDtsckJ
	TfZ4If1Q/CCD2lNB3OPola3oPnYcEU2+lLw==
X-Received: by 2002:a05:6122:eca:b0:5ea:e223:5437 with SMTP id 71dfb90a1353d-5f01cfc92a0mr13429585e0c.12.1796755412954;
        Tue, 08 Dec 2026 10:43:32 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f052f26479sm13207e0c.2.2026.12.08.10.43.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:43:32 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 10:43:29 -0800
Message-Id: <DNFKMW3QE7PF.3V2E2MEJM7JO1@gmail.com>
To: =?utf-8?q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>,
 "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Song Liu"
 <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa"
 <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "John Fastabend"
 <john.fastabend@gmail.com>
Cc: <bpf@vger.kernel.org>
Subject: Re: [PATCH bpf-next v7 0/6] Improvements to access module BTF with
 bpf_token
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
In-Reply-To: <20261208-bpf-relax-get-next-id-v7-0-92919eb64f08@toke.dk>
References: <20261208-bpf-relax-get-next-id-v7-0-92919eb64f08@toke.dk>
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

On Tue, Dec 08, 2026 at 10:04 AM Toke Høiland-Jørgensen <toke@toke.dk> wrote:
> Changes in v7:
> - Use libbpf_err() in bpf_program__set_attach_target() (Alexei)
> - Rephrase commit messages in patch 3 and 5 (Alexei and Sashiko)

For the series:
Acked-by: Alexei Starovoitov <ast@kernel.org>
