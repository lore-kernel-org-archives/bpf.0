Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576372;
	b=iMoh5XXT0CTS1+07Hv2pDFox7m+KUAtpeNfms1YEd/M91fT1W4NLszp9Rzi5IYu4Xbp5
	 YNz1e8Lml8OctehrURy2+6eZ20xKNPveJEOxZvYtEhBnWyXpPUagEVQMrXX87AQ5LJnUb
	 /n62GwFIcT5q8YA9V5EEOEFbWDumukJEsYOAWXH0wKxGEGFLsFdk7jnS5Y9nfVr7MHxev
	 ap2X0PqF+6/aqtY3nEIQSSX07A3f/V0t6S2nCH9VPLkTURCRM0sstxmQF2u9aSG0678Zc
	 IrZbLolNTASwdRPguD2hqPWDvw6/hct/YzH2GZ/0RLenosbpF97G/crTcaXUrQS4uWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576372;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=yuFMGLodVxOZRiSLohc2KjBepgo8n+3YQ7SMLAp4xv8=;
	b=YY726Wu8E5ijq9mEIHd099Y3fjAbPJIqVXaeCl7Ktdez4RKTEIDn5T68aNsV+e/ODiX4
	 mEIHXwZ/FDOTMLehO0pU1gqvJyO3PpFlglDhZTbGdGI2ApVqYHqpxz46gQB3xkraXakEY
	 kNtIi2l4RkniftEr7xIt8iehgO/YbTywvjmJVlxNDOEjam9LO+WRrxrOBn5+/CKavab79
	 tktxP1CWXJkogO88Z1EC9FhD3xKf7ahDJZRgfJv8G5AzvMWXZPvXQ6GXS3809dZySoRb2
	 ZHeL41/UEn7QtyLCI9sB/lKnN3xwiQ9GVE68Ia2jm6SRO6pU210sCBKE6nC6uwdWGug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qasGVYo3;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AA80606A32E
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 06:46:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AA80606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qasGVYo3
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce1b8d16c31so783076a12.1
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 22:46:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797576372; x=1798181172; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=yuFMGLodVxOZRiSLohc2KjBepgo8n+3YQ7SMLAp4xv8=;
        b=qasGVYo31NEsHAASVPVaR0btARzOsqtnhXtj4328gSYBUeDopQdaQnfpEabb2RRrPM
         AOgNqBoNN+CZ2YVYzS82+DOzc04PuG8G0QVjxpt6ch2jlYSTxHqu+9vxptATR9ZDM892
         NjtDx9etvB18q2it48wkG0t3WUrgA54eaLJ2yazaQtpFy2kpf/97KUtknTd97F4d1KRB
         If8+hp7Bs/W/s1hXrfkamFjix8ozm14/7xDoI6vLMLJeIgfWkEz+aNpMJWDnp/UKlgQ6
         1SSerQyEZ0niBNxnnIzshvzuSZLiz+NvQTAGhraVqKQINUf0CegIO/h1YvMVpa+UK8o7
         mh1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576372; x=1798181172;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yuFMGLodVxOZRiSLohc2KjBepgo8n+3YQ7SMLAp4xv8=;
        b=Xo9351m1NHG/hJJFnijCRk4wsyaDT2UbeC6lr8S2rCSmGdhsr7+nOAMnraTp3dvKVp
         REJUlKq/TMuI2OQjFlIuO0Ttj1bG+UYcblR6prAgccjUSYyPGCJGvWXRr7eRVm1aXcfj
         q8HGyNOBPG75FoiO3KoR4RtXCHCPIBBJz8Lv7GZUeF9dB++F4uoOQc1KodOCYOOYJS8b
         io2ppmWBQKWm6tTcc82Xbt2TIm4/nDbE2b5A/kYJUGolhCqSn3grD24b7F8E5xFj3ERE
         FEPAkU/8rInNAXshd5ZOfl5xjd0z/liBggsj7HS7pAVhWcIyMQxs8Bo6YlAL0iiV/9u7
         3p2w==
X-Forwarded-Encrypted: i=1; AL+hErH8DFFuzhW8ty+sr3+vCxRhn4OJnShnbxA9AA8AjOQx67XKiui8JuZDTwi1Knc7ccf4XMM=@vger.kernel.org
X-Gm-Message-State: AB4q+uF68mR5IKFCLOcAoPax2wc6CCPgRo3hUV9QHUIHgkc+7HQP/aKh
	OJca5UtUI2EvtUofcYno71vezugv+qTFdcfSBMFcU5n16uSQcdShkmaPQQlIUnAO
X-Gm-Gg: AZFdTZeazTpMDlkQlBxRPVhN+qVvpdri9xyLIa5A9II4bZFEUT3zVncGXDCanRO1flD
	52Hl/lWXcc4v0oQLSxvTh8PiuoUP8qWmkvZozXjS+o6HGATLOYLLdFMEw2h4xv2aB477H+3MY8w
	lJWo0uneBpjdRMTxbitewEghebDKb7WGwH6s0Z9Z7LvqTVII9KX0aUlswOFKP/ITHarS7sX242l
	E+pfAixSDwbVNkqJ2nzViaeiA3UtBWTzF31u1lJorRMDAufH5JdHedxLPKwxk8pK1puNlmKwSdR
	RUWG9S8k106/P5Fh/Aj2Mot9zzpepinXRxpO+vRC2FFqM3o/5ziqnFEMYpjFQNSx/1C8O4Q7b5B
	IasCxsLbZELmYld4sqDNRc3q9dtwTSoDOFH3smQwnPXeeqVdjlDLMwrIMEnGWnLvWM9a6eL4S0/
	nuO8AAsljZxnUT5+oHjo6ZTLcCHfG6ycbdoC5PQAyl6mMflUVCPC4EU8LgV7y+EOrvQfJRNHyM7
	fiE+T+TzclK4mMos3UMnI6QfUNECfkGfc0OECSVHAyQe6S2LtEV3x62sSABSu6EGEvEpvJvHPzb
	sbVnpu4BiDtsDvPduXMcgNLPOpuWx7SfaZUSeP+EFFDA5TTblLXh1iQRdK7pektPdyNhMMhQMPk
	iKIY=
X-Received: by 2002:a05:6a21:ed01:b0:424:9fc7:c5bb with SMTP id adf61e73a8af0-42b450daf9amr1169769637.69.1797576371567;
        Thu, 17 Dec 2026 22:46:11 -0800 (PST)
Received: from [192.168.0.226] ([38.34.87.7])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3da80d88esm8126793a12.1.2026.12.17.22.46.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:46:11 -0800 (PST)
Message-ID: <c5e5d5ac75a274a634233c47d30f0aa558f2bf19.camel@gmail.com>
Subject: Re: [PATCH bpf-next] selftests/bpf: Fix arena_htab segfault when
 the program fails
From: Eduard Zingerman <eddyz87@gmail.com>
To: Yonghong Song <yonghong.song@linux.dev>, bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>, Andrii Nakryiko
 <andrii@kernel.org>,  Daniel Borkmann <daniel@iogearbox.net>,
 kernel-team@fb.com
Date: Thu, 17 Dec 2026 23:46:09 -0700
In-Reply-To: <20261211214537.41110-1-yonghong.song@linux.dev>
References: <20261211214537.41110-1-yonghong.song@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, 2026-12-11 at 13:45 -0800, Yonghong Song wrote:
> When the program of arena_htab fails, test_progs crashes:
>=20
>   test_arena_htab_llvm:PASS:arena_htab__open_and_load 0 nsec
>   test_arena_htab_llvm:PASS:ret 0 nsec
>   test_arena_htab_llvm:FAIL:retval unexpected error: 4294967171 (errno 95=
)
>   #7/1     arena_htab/arena_htab_llvm:FAIL
>   #7       arena_htab:FAIL
>   Caught signal #11!
>   Stack trace:
>   ./test_progs(crash_handler+0x1f)[0x559d940cd13f]
>   /usr/lib/libc.so.6(+0x3e710)[0x7f40b878b710]
>   ./test_progs(+0x546e4)[0x559d93b156e4]
>   ./test_progs(+0x540d5)[0x559d93b150d5]
>   ./test_progs(serial_test_arena_htab+0x1b)[0x559d93b14c9b]
>   ...
>   Segmentation fault (core dumped)
>=20
> Both subtests check the return value of bpf_prog_test_run_opts() and
> the retval of the program, but go on either way and walk the hash
> table at htab_for_user. The program sets htab_for_user only at its
> end, so after a failure it is still NULL, and test_arena_htab_common()
> dereferences it.
>=20
> Here the program fails because the kernel cancels it. Since
> commit 16a4ef70ff73 ("bpf: Cancel the program when the time of its own ma=
y_goto is up"),
> a program whose may_goto runs out of its 250ms is cancelled instead of
> leaving the loop, and a cancelled syscall program returns -ECANCELED,
> the 4294967171 above. The first loop of arena_htab inserts 100000
> elements into an arena that is full after about 9000, and each failed
> insert still allocates and frees a page in bpf_arena_alloc_pages().
> The program runs for about 30ms normally and for about 160ms on a
> kernel with lock debugging (LOCKDEP, PROVE_LOCKING, LOCK_STAT and
> others). On a busy host it can then take longer than 250ms and be
> cancelled.
>=20
> Skip the walk when the run or the retval fails. The subtests then
> report the failure, and test_progs goes on with the other tests:
>=20
>   test_arena_htab_llvm:PASS:arena_htab__open_and_load 0 nsec
>   test_arena_htab_llvm:PASS:ret 0 nsec
>   test_arena_htab_llvm:FAIL:retval unexpected error: 4294967171 (errno 95=
)
>   #7/1     arena_htab/arena_htab_llvm:FAIL
>   test_arena_htab_asm:PASS:arena_htab_asm__open_and_load 0 nsec
>   test_arena_htab_asm:PASS:ret 0 nsec
>   test_arena_htab_asm:FAIL:retval unexpected error: 4294967171 (errno 95)
>   #7/2     arena_htab/arena_htab_asm:FAIL
>=20
> Signed-off-by: Yonghong Song <yonghong.song@linux.dev>
> ---

This haunts CI as well, should be landed.

Acked-by: Eduard Zingerman <eddyz87@gmail.com>
