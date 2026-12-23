Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997192;
	b=SuRJvEj/xwhgbvwOG5GjCBcWm2s/QtUp42KzEFZnO02AFRtYY45rGBMVqan+L/WL1/PX
	 vmhs9NFXbWWgP4lHdow1E2Q7zXHEdAKf6b8IKTMkPBPrR/hD8zrN3ptA8FxhEP2xjBrEz
	 bOoXKDN9sf9chRKlZ7zRHPQm3ptdB/QMybL6DUI1uW2TbxM24gpg1x+rKhPPFITUXsUd8
	 1oo4XP25rIO4A7p1iY1G8iga+z7Za1TpK0Gw8psd5tXP0Lj3UD0gMuuh9xe0DQ5QyhEsU
	 abPro5f+6jlAmqzpHUdRCR6GGeTTj+ppRofEoaks3nVw3SiRD1rUy18sbj7ReVJWv1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997192;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=OjX9h3Zkq3vtquWRS4ps2T3CfRfgkNolMb47cxYb7u4=;
	b=p5T1/LS3CaNEQFkpLe+ni0nz+H3bQR6wVsBvg5Qse7BnMJs6VPLeaXXeU1eZ/GxRF+1y
	 OUMlMO7CFnwDtott13hzDUjgMkiJ2AGw0LsOOZp4vFpZ8OC1hVsyoiR0OxRpbj9yPqTfK
	 Xyd+k4FEQI719fZ0e9C8M1wd4/8YTkjfhbevuaxW0elNn1ZBp9IYawwBYQClbCO1jFk1i
	 BBTseDr7wkDAqeSKF40QMxXS9Z+SIk+oBhJBcTqVbYZ64H4aqoZQefe1prexqp+63cvmE
	 g0ExAP2RdUPxD0QJnvT+JAIVm/8OU20vzodQAVX6iDSrserKfVCI68K4I2ySWhr/80Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=FmkyGZYu;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BA20606A31A
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 03:39:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BA20606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=FmkyGZYu
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5ffcf1681so2011602c88.1
        for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 19:39:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797997191; x=1798601991; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OjX9h3Zkq3vtquWRS4ps2T3CfRfgkNolMb47cxYb7u4=;
        b=FmkyGZYuGtwmcUzo+J11h53mBbKoAFpx43vE9Q/wIAHRpI5XW+TYGxkdM1Cu7ztmEK
         Zco6qFq+adBe08l1Se0qp6Q+ZTEclMczPZZQWDbHQpX2lfOiYQUPinnRvACwx6j7sDHQ
         NfRMg/6hAdbZ8D2qrVJ1+lzPYUjvnp0HSusWbxfmw3aEvmDTH9aQ2Lxo6kRiWgp3vVw+
         2yqvnEnsoj5n9CBPNWSX2s/SN3hWi6vMcKxgmS98K0f8hZwur1OG1Pc1uhkh4qA5f35h
         fn0Uf4tR+aajpeNY7MaRWW5eysjLIV7yWgSoSgJrZSjQBh9uSXqaU0YYFgucAV3yKzlg
         3D2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997191; x=1798601991;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OjX9h3Zkq3vtquWRS4ps2T3CfRfgkNolMb47cxYb7u4=;
        b=wfNrjEGH7VbGjTlwayCGv0VGIAavmJ3c7uvSoiurCOZsaYICk6TtjwDVMNPHND0GuR
         KmMFuECxFVKmGprMlfgw01h1SO6L3QZ3+zGBVDJ9oXD1MwNBtl6E/3CgVBytdS1ST2Wx
         iczLFlBqLsunzxCyVDBuWc03plcHBs3BXnY0n3rhoYdEM9ao3P2YqX/Beo3SrKPHR589
         jpZyu9+bOzVkYL229AoE5vwGwAM3uFbNPsYjKDhGD2gVziWiMtiSVYr/kRsd2uT/8Lzb
         PDN7tPF7e2EvqfGBFJNZ1nxtSKlIz+Wsp3GCForrcb+WnlCtZuRXFhpZXEtO+PzC0XVG
         IDxA==
X-Forwarded-Encrypted: i=1; AL+hErHHRU4/oiZZDDKqO4O5FufP5mO1iGXnuFAKC8nkBvPwBQS95ar5MLAvtqUI6Nr9mOWRqyU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDg77WT0o003snizZUkQrqn97YIyzGSvU8QJMi6P7E5mD3fnUM
	B7HDjEppqJPmtwGSiOqSb1mK94HlZ93uawSkt4TGkk3rlnjWBWRo8NXF4jfZaGwnBYs=
X-Gm-Gg: AZFdTZf487aKcf/p81xzZFwyd/G3FYICFvSxCFombLPNFuzTxIaNRsOfE32VOcBzMbm
	/1VGXVYgZCk97b+5foyrrKf1NJ81P4n7BAlHB1NbkaZlVSzNwjz4JJ0IRzvAkBd2xKuJ6gsePWU
	hRoaEInjModdd2owlEIkyXyoLXvX4WFoCi5SyP0XRNlxC1E53RCigfpFLoRIdBGm5AgsuZJXGIU
	6lWvP/YCupjbyM2pG0k9B4XbSqae2Qg73tU8KaiCM4dCZxwWRYZahXpJqAPt5haXLDk5M7qrue0
	k4eLr4bzNc9fe56kWUBSxJ7RFLf0mY/0gL/aSmhZ4DpbkiT70uL9iWZtHSKh4Cv8/uqL0Z7rnle
	hsUopK9bdP/XKLyZaRaYUD/o5sTof4hzFO9kNaQhfqtuR/BbS7HWzplK2Iv7tUF8hDITdvFLnBt
	pIr6AUCjEtWKOJpWTJZ6L+F6VLDqmwp1job9FC44YC/3ojp13xIuSudl7udEucuIa2QF8J9x1r2
	qgWvWnYu/goj6ASBIQVZjhhPm6rHCMH0QbpiIcitNJ1yvoQKa06yaRdovZk2UsCkYzRXBHaChVj
	zVbZIjT08D0h2i0Ktl1oaOlbHjjYFAp9n0SIjC9SiZ4eSkc+GiZ5dvTGfGD+S0PccjfDcNOh8Yf
	IAAAihBNDdzpGmPGEvEgrxI6ZgUBpAqdaj5sfd3UkM6Zwzg+Kv+69D6CuTlZdI2LvEZrm+BbA
X-Received: by 2002:a05:701a:cb8b:20b0:1c8:2aa:425 with SMTP id a92af1059eb24-1c9b8e1439dmr3859762c88.12.1797997191468;
        Tue, 22 Dec 2026 19:39:51 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm37831921c88.7.2026.12.22.19.39.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:39:51 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Pavel Begunkov <asml.silence@gmail.com>, 
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Yun Wang <arsenova@a7snv.com>
Cc: Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, 
 John Fastabend <john.fastabend@gmail.com>, io-uring@vger.kernel.org, 
 bpf@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261219034738.2729132-1-arsenova@a7snv.com>
References: <20261219034738.2729132-1-arsenova@a7snv.com>
Subject: Re: [PATCH 0/3] io_uring: fix bpf_link release deadlock and loop
 task_work wait
Message-Id: <179799719037.13110.1515211093001580428.b4-ty@b4>
Date: Tue, 22 Dec 2026 20:39:50 -0700
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Sat, 19 Dec 2026 03:47:48 +0000, Yun Wang wrote:
> Since commit aa001b5a2660 ("io_uring: put request files before posting
> the completions"), __io_submit_flush_completions() drops request files
> with __fput_sync() while holding ctx->uring_lock. io_uring files are
> still deferred, because releasing a ring takes its uring_lock.
> 
> A BPF_LINK_TYPE_STRUCT_OPS link attached to a ring has the same
> problem: bpf_link_release() runs bpf_io_unreg() synchronously, and that
> takes io_bpf_ctrl_mutex and then uring_lock. Dropping the last
> reference to such a link under ctx->uring_lock self-deadlocks inside
> io_run_loop(), and across two rings it is an AB-BA lock inversion.
> (patches 2 and 3)
> 
> [...]

Applied to io_uring-7.5, thanks!

[1/3] io_uring/loop: check task_work_pending() before sleeping in io_loop_wait()
      commit: 70cd010f372233edf428b085b96a17b889ca88f0

Best regards,
-- 
Jens Axboe



