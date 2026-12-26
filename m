Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798262800;
	b=sCvrn/oOvxOsj5f/yplCyL9KQfUBexUt2c1+UR8g/wv0rtPxjZnDwg4wwwvioukndWIS
	 IrBWa1VaEpXP+PrB4TEAFAmMzY7vmoc0b8Vovp2LGgsI9AhSK+JZSD3pFFPc84eQ8amHI
	 VXoUQA5haSuDHHTQRNxBXkE/vMQp2eKMhaMTbru+S0A8k/tkumS52c4OOOuQJzLPWDoVV
	 DD6JQzKyeNiHM0bqgLsU0djN4QwZ5jQ6q7Sz/R6/ZG9HehdHiiABaxdvBVHQS4eGfpfXJ
	 of5jPMxuVCkEvwDB6MQCJUeF6zjj9hNKop9RKqk/YDA3OT5dJkKG5e36ymovK7PtDHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798262800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=hgX0fYTygr5U6pMm0C29UMFUQnzIetLbeCO6SAwWpTE=;
	b=fm2crL4KKvUy8wJwEJneK71ekIbBclyF2rpmH8odIsO1lCiKH5R7v6xaU3SgJSUpVcCp
	 oTCg6H7E5xfsI5XFqB47oopt2sNJi9eeTYI6z7MyslvrGpiVwdrMFIkcZ7XjXKmfZVJl1
	 8brrtSsiX0decJ1+sr13olZGcQJFRe/4EfMcHhMaYXNc+GnaVMEtuItn6H3FKPhl/mHJT
	 2bmoOaU4TENwbPl8R0FkrppjBRa7dR9CRRHpjQpUrDtOuk+AxaZ9J/spHdgimNREKV19V
	 EPc9OoPK5IkAxBwoWVplDNwbR2oIJXOJWEhQ+GWhBtn6WK6NPcWg0a3FqPpVrNjSVBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ocqsIzK2;
	arc=none smtp.remote-ip=209.85.221.169
Received: from mail-vk1-f169.google.com (mail-vk1-f169.google.com [209.85.221.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91D27606A31F
	for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 05:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91D27606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ocqsIzK2
Received: by mail-vk1-f169.google.com with SMTP id 71dfb90a1353d-5f04b691931so1225111e0c.1
        for <bpf@vger.kernel.org>; Fri, 25 Dec 2026 21:26:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798262798; x=1798867598; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hgX0fYTygr5U6pMm0C29UMFUQnzIetLbeCO6SAwWpTE=;
        b=ocqsIzK2QY92UaVCMxVfYjm9TT5WXJZxBEunFNfkvCxkL8lp+6vYTqUtcUlMOEWQJU
         wrqc9div2rspC2XR6Q/uts2jnWwWsavEqnl9Cy7Tv0ULepv59QhomzSCkSkw3FyEibAw
         GidhiaMhs0SFadJ5N52WREPxA1eju5CNgRNJHg9lk1yjqj+/Sf6MolMOGDP7ZxDqWxlA
         GxvZEVKvhYimDmBR9F7uboFu/5OePcIPMYGQ99zhgcQ66mfxWRMJVhNesGs0xNJG7XTK
         3LN2j97j4IGxWuKHamNk/uKuVvQlc1pfZDCFsSYFqhdREZcMsK6qGQFcdOKYD/JVeqNJ
         zr8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798262798; x=1798867598;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hgX0fYTygr5U6pMm0C29UMFUQnzIetLbeCO6SAwWpTE=;
        b=Yq5UZblkNo3poRc/mwdHeJXasYRybZ6q9hfMV67gNzdjIF0D7y/nT/AJSx8AKKh3r/
         pth2+wEZX51GF2Qx8SN9vkzo+tgSrKMyaoVlJtu5r23fc3XO1UZ/AbjeEsnd0njIMm8s
         R44tdVxvJft3eFA28x3HH70aqprylzNhHzTPtDfdePIOK1e1OAgDip5J8EjaI+9SXNbs
         kjAZZx8McY/Nb1w+B28wjBsF7MYpk5whSSdUVctngs7hp7mD+yyLf26yFJFEbkWR41xP
         dYBDFmCqi7uyLYGyZ58XMPx2oMwPJDFYwCcd/NzODublSCuyk269Ywmdppqs/ueXqrSM
         2N2g==
X-Forwarded-Encrypted: i=1; AL+hErHSQJA510uTqnks425VcyUoh6X2sq8f80L3lKxVlaz9G/OUzQLx8cAxUdA8cFfd1mW49/4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmJcLZSi2D7I0JziUJLz/LjlPSbawrx0ZuB1Ktr+PZaNa2Yheh
	0RaUUdMM56eglgy5uSJDtl3slvLiv9nyB7V0AK4Spw+w5+plDElw+soI
X-Gm-Gg: AZFdTZf4j9FV5MI17Ttr6leOSQwLuBqiqnL4csa5K/543x8w8rgWd/zd7DjfLvMxyd9
	98UHXfbMv9X97OBdHrFskXg63uHOO3/tbgYWRKVqDvfDlCy0Xi60kkasgb+fiAiJIIlce6AVDZR
	9U/zbJdgCTxCnL9iP+XfkIquBiYmm6uZdq/5hpVBeHOqB05J9yhfF9vuox5I+zW579p4Sug3Ii2
	tA2n9LxgY4Z3BpRDyLz6v9J0TDjXFmkrRi346fOf791bn3zRCR8V8qTyjv1JOHyFKuWNtsioCdY
	sHVlKWva1hPNcV46U7ij4lvIAmnpjzfaQEmPIjK65Vz5vSbI+eQrqZw62RV0lDqYPJQY5rG/iax
	ptNoSqgZ0J/l7hwXNpm8OoPUq+rV1Vs+MIU43taGyQ13aWUEU+Her/h5PPOQgzLIQ0kl8gOjBnK
	4ohaWNVn22MnQdlAD13lLIA/cfL+75DsMBKcywjFsDy/TfCSz6ne26ziGdMQ2BOoWWAVAiTDmf/
	izR2ta0Zo0+4pKINMimPCwZgqfb+88rP1j9fe+iHn9SuLDLOOJhx42VM/6cssRUumRf6xgRtMR5
	sGueraj2JbowgdbVc8ZRBYVLpBtPF+fTX9sevCuY+GDJ7crbI7wD+HjpOC+nPQiwBeO9EL9jddQ
	HpgutD74E7SULosr47N1k91qCoVqSx8SGt/WEHxWL+Q4py5R9ZBzUhQOrZ5sPFGe1JG9ndczRd7
	7qn2zu5yKIOkdIFnNct0A=
X-Received: by 2002:a05:6122:e26a:b0:5f0:3994:6311 with SMTP id 71dfb90a1353d-5f1f4bfb8cfmr4043984e0c.18.1798262798350;
        Fri, 25 Dec 2026 21:26:38 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d9012763sm5859288e0c.4.2026.12.25.21.26.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 21:26:37 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 25 Dec 2026 21:26:33 -0800
Message-Id: <DNUEYIZ11TUM.1D38N7MAZT1EG@gmail.com>
Cc: "Martin KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>,
 "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, <bpf@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] bpf: fix NULL name passed to snprintf() in
 iter_destroy_kfunc()
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Bingxian Yan" <yanbingxian86@gmail.com>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>
In-Reply-To: <CAKoTxXOxxhoyP4WLdRqheXURumq3nq+uMaxd6NPfLzqJmnKpVQ@mail.gmail.com>
References: <CAKoTxXOxxhoyP4WLdRqheXURumq3nq+uMaxd6NPfLzqJmnKpVQ@mail.gmail.com>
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

On Fri, Dec 25, 2026 at 09:01 PM Bingxian Yan <yanbingxian86@gmail.com> wrote:
> btf_name_by_offset() can return NULL, but iter_destroy_kfunc() passes
> the result to snprintf() as a %s argument without checking it. With
> W=1 and CONFIG_WERROR=y this breaks the build:
>
>   kernel/bpf/pads.c:223:39: error: '%s' directive argument is null

The build is not broken.
Looks like you ran 'make kernel/bpf/pads.o' with CONFIG_BPF_SYSCALL=n.
Pls tell your bot to stop doing stupid things.

pw-bot: cr
