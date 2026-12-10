Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871343;
	b=cibLtumd08oTmbjnPmwyi8Yv72gLF7+e0AL63BXK2ss2GxHhKvblUFmkemhHVKsbXdjL
	 kedRtBXMnlx2lXtumV1c5a/0gzCldCl9SwvMd23zXDRo1oxtzRxA5ve2pAOQQKjBbpnxE
	 3/xFv8kfxm+QeEC1HeOsi7TGuk6lP0uScWkzOSRHFIt6+WPIjeb10BLZm+dEDsdSQFATG
	 7TKx14e0dSVEMM5+Z1OKpxzr2UOvGYnm96c1ullu495wYqxZRgV+JEEa81sT6k0XzuiGU
	 bAH/MjHFXpFNJOQgwoZMfoXiSPdizUhTXBKh/MGbSR4ksG85jW6gKoNUWh+NZTWRvwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=42qxi4UDniHZ+TR5OsZCy4YVhUSQeNsJqN5e2jTZsIs=;
	b=gr0k115//RAVfMChVeY793/rIRGT1Psavg6NrzxaYrWe3v7BaUAGXHlNI2/18gua0dtX
	 mHfV2BDzGxs4ig3I7YC0THeV4ZovprJ43JtVIAS7HnVX8hkZ+oY9+5rzRnvbN/NeuFo/V
	 BnQsjYiCNwTeKdGs/bwFHOpJd2LQu1FNZilJNKCGFlZdDIzCNn+f12JlysoEv2+w5ZqJe
	 wQ4vT1b1DbPSdLUq/3+mhp9zvcD8zn5IUKMfZyw2Cxzw4/HeBL0kwMCQDLRUD3R/Sh20d
	 ktaiWWdb8B5J84UQTToxzTFY3cKuBfJrwO+fGHfa6/cV1FVMx0zpjORc5BOzzDvc9yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xCm+HTil;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BFF2606A31D
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 02:55:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BFF2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xCm+HTil
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f04b676219so1240285ad.0
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 18:55:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796871343; x=1797476143; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=42qxi4UDniHZ+TR5OsZCy4YVhUSQeNsJqN5e2jTZsIs=;
        b=xCm+HTilb2uQch/5TLEgaEXAyXiue9yRZw7bK1/gGKeybHtLWRL18NGRMFCfGGP+vl
         kMSK3Lbm20U2j8U3IKXtFk/0jcWx1mhZLyJEFIgoZD6FsBkibGv0N0IBholX8lpkpqno
         Iwiybo8X0R073PKb78GXIcsxBDNp3Qq1UWKvUPIxiJt/T32pJBelshl36994TzR2cPOV
         jvBgQUX/QdTHE7J+YJlBjKtXO6eQuUrrR2hmB+IvolgOfF4Y0K1SY3m/i2xGQH23opRc
         76CQpDCWFSQED8wn4U8kjN6r5B2WX86JZrm1nkfso8yzArStIrcO+rWGWmsH6uYw8Czu
         esUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796871343; x=1797476143;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=42qxi4UDniHZ+TR5OsZCy4YVhUSQeNsJqN5e2jTZsIs=;
        b=WjtQ9DKIoO9+3RMlPcos+KuUqhcfTMKnC0HZWG1l+lJNO7r+XBXOnm7QFZC1+ZQdGe
         BOCfwKtTzz4yqTwMZ1WLqqCBtQ5nDarBuhJ+eKEGoWL83U1hKiq+ZkdeQoXtGMSoy8Fa
         zasjSyoRXwCJAbDyIDB9Wf++Tq15CGlmInjoM0ecJeBk21OElZW0e/cFaddHW2Nj1KM2
         27KUeShZVeCxjYQ2PCrwc5t8QI0uIZ3v7ATHR6n/cP5SZ5W6vxoF5py5gE2VrA8idstM
         tVjs8mcaId6zi/UcdjLc6xhg4xc2QAQfviNAIpYBJx4rNty5N5OwEazS+6lC/DCWn8Tb
         lsGw==
X-Forwarded-Encrypted: i=1; AL+hErH4NMZgPUGo0dETXwODQk61n+QrogA8vURwErrVsPB8RYyeN5EP+RJuYY1kR1vUlVM4dd4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7y5jUyvhVzx0T55BwfO2zKuF+d2WvD+vbIQN1O2EzeN6Q8jcb
	PRpkzUtigVuCU2rfYWBY0HqxDpB0GdnFkWzA7b5fzqq80nwfiWO3IjIT
X-Gm-Gg: AZFdTZeOdGy6lcJR1EJ2FFcn4npwH79xhidgzXMUpSaX7GB0XyiGdv5jye63PmC3izG
	rY8X5x7BEHq9ybG4ZOEvtlAn2tDow00KJfRPKFCgSPyxrTIdrX7vhBwHg/vg7YQcK+YMYy4dcNr
	jE7FICuxJNYGTg71XZygvF8p9Ay3RDrLis9Q9XlQgVx39YEHErsYmXcuRZQPlxR8/w9UVy5falv
	T5tZQln4agrARKXVwbu7JCnhMZwhP3xxYyrrw9XGcgTTk3lbSxGuf6M3gv0XGlKzuq4kJCXENOR
	xEcVnSZi7npQ0W+lvoqFJAweTUJfaQDiwSgprh874h6SMDepjoGMOqk3wwWVdMCxPImchjgi24k
	a5BQQOR/YhCRAz4Jx0hsoXJwLaEvTTnt89PdmCWzxNTvEldjvuoyiRzU+RDkcxWLicMqtTUYDBX
	8CBoGsJj/1/N5kQSN8Xh4PzWtLyQDqnWfGgs+EodSf8yniwcZnbbfCpZ3nV/lnlGLO34x8rULrU
	p1Qx5GEE3Ns6ADisOyh46HMkBlN41aagOHmZVqBpzEyBQsAjZ5q1J3LbvqCXdQKqPKmAkL+etCA
	n0HI9se43IeccZ2qPH3ur+8Op0WnrBIipuZXZSfa2ZayDlX5S/aPGl8DdvssZaroBJKA1CRp6of
	5EDQzbiwuIJC3Rb1WLAEnHsK6y+5HP3aY5zxj0n/BDYoHXPthpwbFAEg=
X-Received: by 2002:a17:903:1a0d:b0:2ef:e465:5049 with SMTP id d9443c01a7336-2f42c559992mr50198235ad.10.1796871342476;
        Wed, 09 Dec 2026 18:55:42 -0800 (PST)
Received: from localhost ([153.61.198.245])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f66a0sm27624105ad.65.2026.12.09.18.55.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 18:55:42 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 02:55:41 +0000
Message-Id: <DNGPQAKDJAXG.2A5A5HFW61J2Z@gmail.com>
Cc: "Martin KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>,
 "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, <bpf@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf v3] bpf, btf: allow pointer-sized ctx loads for
 bpf_iter on 32-bit kernels
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Wei-chung Hsu" <weihsu@google.com>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>
In-Reply-To: <20261209234851.4015095-1-weihsu@google.com>
References: <20261209234851.4015095-1-weihsu@google.com>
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

On Wed, Dec 09, 2026 at 03:48 PM Wei-chung Hsu <weihsu@google.com> wrote:
> Fixes: 659b9ba7cb2d ("bpf: Check size for BTF-based ctx access of pointer members")

The tag invites a backport. Old kernels don't zero extend this load.
Before
commit 7ce090afbf72 ("bpf: Infer zext_dst based on static register liveness analysis")
check_mem_access() sets subreg_def = DEF_NOT_SUBREG when a ctx load
returns a pointer. So the verifier adds no zext. The arm32 JIT adds none
either, because verifier_zext is set.
iter/bpf_map on such a kernel with the JIT:

  r6 = *(u32 *)(r1 + 8)      ctx->map. The upper word of r6 is stale
  if r6 == 0 goto out        compares both words
  r2 = *(u32 *)(r6 + off)    map->id. map is NULL in the last call

That's an oops. Today the prog fails to load there.
Pls drop the tag and target bpf-next.

> +	/*
> +	 * On 32-bit kernels, BPF iter context structs wrap pointers with
> +	 * __bpf_md_ptr() (8-byte aligned union with the native pointer at
> +	 * offset 0). CO-RE relocates loads of those fields from 8 bytes to
> +	 * sizeof(void *), which zero-extends cleanly into the 64-bit BPF
> +	 * register as long as it is not a sign-extending load.
> +	 */

The comment repeats the commit log. Two lines are enough.

Also that's three versions in 71 minutes. The code is the same as in v2.
Pls don't respin only because a bot said something.

pw-bot: cr
