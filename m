Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796095060;
	b=zF9QY7L5FlmYgleFdnlHQbSVNa1bVR7LtCaPqwvltt1kU+zF2PxV/k3hEBA74joLvrU7
	 /ADja6As3JX/0PQVKjW5fcOevRUaQoB3xuosnK/Qq55j06/oVkZPOmg9znjjWoms6IcOL
	 b3Vs/yVfzR3C5rM+OClD0nlImlcl+Mie6lXRtsxZEMrqXg4OkTIRcBuSImdWGUbmmcbcI
	 w28iCBhFARREOfNVl13XsXd3BywOMe1OmkYSgQhMZE9jDfcT1pvcYS6bk0UeOfENQcceI
	 flpEJUc7Qllntkkq08YW6IfueS+6h/euJPymuBZB6dQDvvVfBuFaGddVuQ1GDZQRRcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796095060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To;
	bh=n/NE2l8hATlgy9guA+Xgzytay1iAgHxqC3UnZ23t8xc=;
	b=01Hyu3hCPh4Hwyqduu0EqvDfs+s+Uy3KpsLMCXZUt5TSeqKOtD4rrIMjO8qc89sfZYyv
	 bd1UDEZU3FssaCWcXkciB2dy8tvGjmNnoRPbNFfORt/whrcuobQM2O6Br5e+9WZxl9qi0
	 XSES5B9WV1fZpadBPfexAp5BP9n5ElUPbHhq0bzMDtCO6d+xx/XvSOw4yvzZFDmmgLQrW
	 bCDxxXJWp1HYCi1i8JI+uXbNjtMQQN3LVbo1vFeixDjqt7u0Uhp+p3KpEMsxx7COQU1r6
	 8GtdTB+mH9JjR9ZhKU9V7HERd3PQHYKDPiMGffm3EekYL3ep7ldtOYkW0vuqhqbVALQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=exKSynwl;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0A5B606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 03:17:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0A5B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=exKSynwl
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2e9ae391a05so76158915ad.1
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 19:17:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796095059; x=1796699859; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=n/NE2l8hATlgy9guA+Xgzytay1iAgHxqC3UnZ23t8xc=;
        b=exKSynwlW8VAVXCu/NWPCUpGfFRD8ZCKWOu5GO9oBKdwyctJ5TjDwfUD9v2kAV5kKJ
         AWR2pMfNlPgUsIwg3RDuewOPF/MHrvt7JeRKcs0+4lYe3EPboaPpl2w1NC4pBtHZX2V9
         g71nWXN7OdXSLylWMzgDsBWDr7cbnaShWRsxOiCC2Iwso37onFSdF7y/kdZcHtaJ9I+K
         UHZVb8V8F6/leygprxv7as8yAeEg17JpUBVy1awwPfvf/vqOhKPRgtD36XMk6KFLJ8xX
         QEize+x6yrf4Gm3Nml4rmFLMMCbnmsb/crtf7ww16obHrq/3yzNwOrIEpJIgyVAxJ+OD
         c53Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796095059; x=1796699859;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n/NE2l8hATlgy9guA+Xgzytay1iAgHxqC3UnZ23t8xc=;
        b=xFAw1Ix9XDJOna5JcngVXTto0Laz0S/VxRJdZa8u1/LyumBwlp2ns6fLUkrAPq9vzA
         XhzHBOyLq4wECTqPZpwU2E+qRAXrX3T/GQb4Ru/LMvlgAPGY3UIPcbpvsj+kgTSeEqEp
         7QfyBvlUXZUyANDVgt2mC85Neh8KQ/Yl+SwxsvwgtBqCNa2+wQUHy3Ad0uAgqtRG4jEx
         mYONSRSxDWwbpZC4KpZxMu5o7F7quHCpkjuDR0N5IBZX4xMVpvihMDLnrd9vQjlnP8w2
         1qba6EP5jVn+4oGxegYmTJDpTJi1yIAoNgl/PwVfoNYFTcGjVryyhbq75MdcBLp5fYuZ
         66Rg==
X-Gm-Message-State: APuU4Z+KxgMYYVA7MWI2vtvM77+tfBzP2HWKG0iOrCSdLML3xcCwba2p
	XgDn1rw0SBLFbhdpetsmc/+Ho1foCBS2C6oBRlHLq1WYWepwJIrjhjlK
X-Gm-Gg: AZFdTZeWq2pZaI8sPVzHpP0V1gyeID4lkJ6oxRlztfY97WxCj5/MJRa7Eux6JtGgj9R
	/+kCS3LjLzjIJqD5OkxXbBiVg8rUCVepAhC5hcUKCNNGfwLDwI294aQ6aOPKYdmByWoS0Wqs57C
	ngpFPWrNuQSMWdgbqp0QtDpAuQzAx8sfCpK2xVDmVkoYKhtiQt2TgB61k1whZ4bStHF5XXlaSJB
	yXEwD3xDlwlJlCOc27lP5lh4RpxRG8kwr1St+mTwYyYISBUT5JZAc/NOahJyE/7oyaV2/6gedMa
	9Rn9QGIHauonoA2G3IXe57CSNP1fa3P1H9SdFpVXjmjhWsTNRspU8Clt+fpR8B4q44qQukEChNe
	d/IwipGc6ziUBsVfZ3PrYHnbTysIvGbG8FuPlIy0giNZAC+AsgLDx/4qZERsoZX/yhlGQpFHhvU
	sctLVVPVHHnQT4IfoN4p3UFMEYYgV9xIA7IPKYmScP1McD1CWPdh2Tl+cTZd10mzDNfxCBpDwjr
	U0likiQd67yIL5X+TTDwdVc+buJB4R/xCrVMI0XARYnU324KcwypYK0k8OYafilvxBE+JhxspU6
	8JGetoTi2wpsouCz3ue13NmBJ1rmTmPDhajpXX0d6jfICtLh0D3qzfb9Hi1UV4Otf1znQcM0Ldj
	nWHZRULP1H4yhtqaecZm63jIeTV3X/q7dFQ==
X-Received: by 2002:a17:902:cf09:b0:2f0:d976:655a with SMTP id d9443c01a7336-2f0d9767e3amr152800585ad.9.1796095059052;
        Mon, 30 Nov 2026 19:17:39 -0800 (PST)
Received: from localhost ([153.61.198.247])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0b5647b94sm124178865ad.14.2026.11.30.19.17.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 19:17:38 -0800 (PST)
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
Date: Tue, 01 Dec 2026 03:17:38 +0000
Message-Id: <DN92K6ZOESRF.3F4B146XQP25R@gmail.com>
Cc: <bpf@vger.kernel.org>
Subject: Re: [PATCH] bpf: Mix the seed into 8-byte resizable hashtab keys
 before folding
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Peng Hao" <flyingpenghao@gmail.com>, <ast@kernel.org>,
 <andrii@kernel.org>
X-Mailer: aerc 0.20.1-355-gf870624f6c37
References: <20261130140332.80373-1-flyingpeng@tencent.com>
In-Reply-To: <20261130140332.80373-1-flyingpeng@tencent.com>

On Mon Nov 30, 2026 at 2:03 PM UTC, Peng Hao wrote:
> rhtab_hashfn_long() folds the two halves of the key together and only
> then XORs in the seed:
>
> 	return (u32)(k ^ (k >> 32)) ^ seed;
>
> Two keys that fold to the same value therefore collide under every seed,
> so rhashtable's defence against long chains, a rehash with a new seed,
> can't separate them. Keys with equal halves all hash to the seed itself;
> bpf_get_current_pid_tgid() of a single-threaded task is such a key.
>
> Inserting 20000 keys of the form (i << 32 | i) into a
> BPF_MAP_TYPE_RHASH map with max_entries 40000 on arm64:
>
>   random   n=3D20000 insert 0.285s lookup 0.154s (7.7 us/lookup) insert f=
ailures 0
>   collide  n=3D20000 insert 3.896s lookup 2.460s (123.0 us/lookup) insert=
 failures 18447 [Device or resource busy x18447]
>
> Almost all inserts fail with -EBUSY once the chain is too long and the
> rehash doesn't help, and lookups of the keys that did go in degrade to a
> linear scan of one bucket.
>
> Use jhash_2words(), as htab_map_hash() does for 8-byte keys, so that the
> seed affects every bit of the result.
>
> Fixes: 9dcbb5045fe5 ("bpf: Optimize word-sized keys for resizable hashtab=
le")
> Signed-off-by: Peng Hao <flyingpeng@tencent.com>
> ---
>  kernel/bpf/hashtab.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/kernel/bpf/hashtab.c b/kernel/bpf/hashtab.c
> index a2d0bfd4c3ec..6cdd8e1dc2bd 100644
> --- a/kernel/bpf/hashtab.c
> +++ b/kernel/bpf/hashtab.c
> @@ -3029,7 +3029,7 @@ static __always_inline u32 rhtab_hashfn_long(const =
void *data, u32 len, u32 seed
>  {
>  	u64 k =3D *(const unsigned long *)data;
> =20
> -	return (u32)(k ^ (k >> 32)) ^ seed;
> +	return jhash_2words((u32)k, (u32)(k >> 32), seed);

Looks like real issue, but please benchmark it first and cc Mykyta.

pw-bot: cr
