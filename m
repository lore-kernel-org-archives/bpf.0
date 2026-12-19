Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797663463;
	b=0dlpm+sLmG4Hnj8OuaTMHhyXfKF/yokRkToZ9Ch58nP4hkQPrvL1kG/mxtHQzJsnvnAH
	 g3uqDdyz3E12U9noFii9qJFBoqrTBn/EKpm+86o+bd5kMmu7yuEqmByNzVFY3iLvzDkY0
	 4H9xpSBwBFCYwzl7ZEp+RlgXXkwq3rvdgcqj7rzIGmi/zlEmojQOtvVPuCZ4OPeTtFgfp
	 5lww6XafHVU7TjcnmASXtLB9XZhtE0a2l6S3gJoLI3YkSySJG/IsOlkblohs2CBu/ZJuG
	 FK31DihBTsALl1sdd92RFoukkbO9z3fAa8j31cnr98duJU4lSf3Xzek0gPN77vKMtXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797663463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 To:Cc:Subject:From:X-Mailer:References:In-Reply-To;
	bh=2fE8B4iWTmMCOb9F3l1KktxTILUm0qaBPPLCCvOGr8c=;
	b=CWchE2tYgpQynuLi/eypULWd4v7x044bxlW0mrCwqbEmUI+DTlv5P41g+094cDODDyC8
	 +wf4jFQnszomNWHAk8vBRI0Ixguey8eQuApa7hWwWPUpC49KWvL0vCKgu6OOUzD3DabBy
	 FPJiwE9gL+TxklnK4VwvX+w3TfwJdFK0Hp3ruwbj3C1/Qm/snBOIunx2yL94AHWcuMt5t
	 WP1hsBIAdaCS5gMvTnm22oV5SJEyDSd7o5SjRm7wm7u+5uffLp7yk6rHSq8FA+cqyOic0
	 j1LmaNagYeDuPvMP+jh0XVDym1Aa+dH1XqT1Nsvf0QNcwlGH5KCDDmIC9Zsu1H1P+fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wADBzPRv;
	arc=none smtp.remote-ip=209.85.221.171
Received: from mail-vk1-f171.google.com (mail-vk1-f171.google.com [209.85.221.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65466606A32D
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 06:57:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65466606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wADBzPRv
Received: by mail-vk1-f171.google.com with SMTP id 71dfb90a1353d-5f1da282e4cso132623e0c.0
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 22:57:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797663462; x=1798268262; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2fE8B4iWTmMCOb9F3l1KktxTILUm0qaBPPLCCvOGr8c=;
        b=wADBzPRvXhFB1NCFdVZQmQM7o3jJHr1xqaOEuwYU47573rQ4Ag89NupgvcwliPWGY2
         zWNYtRx+K0vOzzn8NPFR2ANZJ+G7GOF5FZT6CFMnG+WJjjOmP30gtPEs7ly1sM27eSh8
         P8H8uDDK1DF1crWRy61OEbNPiZmz88aZUbgf/WFvWdd12kxPeBhN9l+jvNqle29QiF5/
         fqGm/yxlB6MWp3c1WD6PKSwUuo3hc3sTNCrm16PH4/ZyEmYt0BonRtVqvwogWGZPwbbq
         e/VxaACKYCdVKYXuO8iqDbMpsu1shPbv0f6azUVynWf7qZugrXjuP5wGKVfGckH2ERyx
         pcXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663462; x=1798268262;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2fE8B4iWTmMCOb9F3l1KktxTILUm0qaBPPLCCvOGr8c=;
        b=2b1IDsVuTk4a+4khBgmDFTIScGw0dlHtqVlDxrRlxAKirHbNz2ghHGclsWnKKSIZex
         ht9cQKjzMXTDDFCICaBPyi8Rrwg54ldDxEQSak8Y8gFos5J2daikJG0vuUOtm6kGYU5l
         cJWr+wHgPELpwqWC+jfhMLvaPhVC7GRsGFfm7PO8g4Ya0LiW2YPFPL0lXyM4DaJV9tGz
         3TojHaY8zkg7CCgnmwoWkS1iZd+YkTQdtLJLA7zPrJpaI+TG5RHJJODYuYlwHTJfVlIX
         x5zMNvADFlMLoOmroUyt9dG/rdEJomLsDESg8sE177wCyUHGXNLRyOmWeMoVhitopE68
         0UMg==
X-Forwarded-Encrypted: i=1; AL+hErGjGl7UvXNP60oTbd4UTUwg19jtVthfbK27knrZQMgs5mj5OE8NNiROzp14L+lXQb4SdB8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhd/x31VZ7PrQHfhJQWuDeTSx2dqOyC4EyVxT7f0KUXvrTZeku
	mgNfIbvsQ3TXGIDjZh9ARPpkcZSLTnTUDVX85HaaWKTima3adkQHsFtm
X-Gm-Gg: AZFdTZehM250EffFJoRyfwuISgToIiE+TimsFYYywQpqgecsRQu04cRov26mc/+8oBL
	QQj9OS4HgoJUniEt1R2HfTQlaKNZ2dctxyjCcsdPjM5bt9f3Ea/15z2mGrXpj+SraM1n24nOD5e
	yPek7Tz1lgepujTSFpTVHzeXlAhRlxmXTkLCQZlYfc6IGpTPeiLbJepURMiMnxYY9OygCQPXCT/
	m7UyoEHo4I7fcXfo4Yacf+biiil2VgGeVNBOoo+VNXa9E2CYpwiflv50lPbM7qSXEwviT3BmkFv
	nzNbyML5B6efdGu46XABjPjoCrdSOFBVUkptG6W+3ZXHxkcEDJ2utcBuw6e0nMLS7SAXkWz1WF8
	XZVecpCF9VNlhyqwOHO1E0f0yccNFdm4wQ9FSV3v/dgQQlY0DmkzfSY0uNKorD3QwkaoBrh9xfw
	Q5J9dv+zKLG+wiDjL9SCTWNYKfcbXkwr+1QtTs/Ffl4dU9+ja7vHPe7o6ZR4RArrSLb8EMg+W5K
	s7pRLYRcqAZOC7oXEoDZWLKp399NNUYV84QuvhMd+mRTwWZv6rZRZ7k40xAXlUEr+lL2a6GUyOG
	Ky5ojkD1xPyYu/vBOmwUvjgx+DcyHgTMJMDWlE5xBy56m+rF/pkImSTvyn2fy8GkYnqc3ix5Xwd
	vbMlLNL/mjJnr9sMCRL4zUySXoLRudeoS7jHVg5PAiLVIuYQQXZFcAko=
X-Received: by 2002:a05:6122:40f:b0:5f1:ca3e:8e54 with SMTP id 71dfb90a1353d-5f1d4be2f45mr476734e0c.21.1797663462173;
        Fri, 18 Dec 2026 22:57:42 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d902913esm226522e0c.10.2026.12.18.22.57.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:57:41 -0800 (PST)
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
Date: Fri, 18 Dec 2026 22:57:38 -0800
Message-Id: <DNOIIFZIV8I0.1I1MJ0J90C5FD@gmail.com>
To: "Sanghyun Park" <sanghyun.park.cnu@gmail.com>, <bpf@vger.kernel.org>
Cc: "Alexei Starovoitov" <ast@kernel.org>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "John Fastabend" <john.fastabend@gmail.com>,
 "Andrii Nakryiko" <andrii@kernel.org>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Martin
 KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong
 Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Stanislav Fomichev" <sdf@fomichev.me>
Subject: Re: [PATCH bpf-next] bpf: Fix target BTF use-after-free in program
 info
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
X-Mailer: aerc 0.22.0
References: <20261208084452.223986-2-sanghyun.park.cnu@gmail.com>
In-Reply-To: <20261208084452.223986-2-sanghyun.park.cnu@gmail.com>

On Tue Dec 8, 2026 at 12:44 AM PST, Sanghyun Park wrote:
> bpf_prog_get_info_by_fd() reads the target BTF through aux->dst_prog at
> function entry and keeps the pointer until it fills attach_btf_obj_id.
> During the first freplace link attachment, bpf_tracing_prog_attach() stor=
es
> the selected target in the link, may drop the load-time target reference,
> and clears aux->dst_prog under dst_mutex. The saved BTF can therefore be
> freed before btf_obj_id() uses it.
>
> Move the target BTF lookup next to btf_obj_id() and hold dst_mutex across
> both operations. This serializes the read with attachment and keeps the
> selected target BTF alive through the ID lookup.
>
> Fixes: b79c9fc9551b ("bpf: implement BPF_PROG_QUERY for BPF_LSM_CGROUP")
> Signed-off-by: Sanghyun Park <sanghyun.park.cnu@gmail.com>
> ---
>  kernel/bpf/syscall.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
>
> diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
> index b9cd3d50dee5e..6f04d8bbc679f 100644
> --- a/kernel/bpf/syscall.c
> +++ b/kernel/bpf/syscall.c
> @@ -5427,7 +5427,7 @@ static int bpf_prog_get_info_by_fd(struct file *fil=
e,
>  				   union bpf_attr __user *uattr)
>  {
>  	struct bpf_prog_info __user *uinfo =3D u64_to_user_ptr(attr->info.info)=
;
> -	struct btf *attach_btf =3D bpf_prog_get_target_btf(prog);
> +	struct btf *attach_btf;
>  	struct bpf_prog_info info;
>  	u32 info_len =3D attr->info.info_len;
>  	struct bpf_prog_kstats stats;
> @@ -5633,8 +5633,11 @@ static int bpf_prog_get_info_by_fd(struct file *fi=
le,
>  	}
> =20
>  	info.attach_btf_id =3D prog->aux->attach_btf_id;
> +	mutex_lock(&prog->aux->dst_mutex);
> +	attach_btf =3D bpf_prog_get_target_btf(prog);
>  	if (attach_btf)
>  		info.attach_btf_obj_id =3D btf_obj_id(attach_btf);
> +	mutex_unlock(&prog->aux->dst_mutex);

I don't believe it's real.

pw-bot: cr
