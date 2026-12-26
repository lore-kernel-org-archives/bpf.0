Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798267735;
	b=evyKMC0Du0svxwuUSlhQ5ywTnRzX1oV5i/Emno7QqMsyhR+/UbbEoOWfwdhFtf4TRvYL
	 Oyy7cx/x5mO6je8NWqSyuAQp9Z0UpZ8KUSqPG4axgYxDAWg+GvmTVrho7z0562Sikyfxv
	 madbooUKBzI3HQ2eFei72cqSL9yMQSX/145pd3dVgCQt5rhjTNwnl/7GQ6c3BGq7hnco2
	 NyKyF8hnWN71dyJ+zAVVWY7H+bh16pq7Gig6Ap+t9hzysc7eRvc2UgmUUxO5UHQjX/JDt
	 QL93QGIiCAG+HC6qNzC+S2Q/SnkbuTT6YK8PnBhzQcYyCcguuH3iA2nY0POwVk79LLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798267735;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4u8ZixgX5ii+2XJTZlJmwqgvVRZLFyxjg0Y2gzGlghE=;
	b=k8l7dtU/h4l03fu9n5KJ3X5bn06s64K0fo3hrdDCd2jh+/cajZVNaSWG8Wf2PKFvlJGJ
	 8f64ZtFmzY0OYJQgJYHzoFeFRiX9IYQszAbSxmBQXX6dgdBeIfLm3VOxTg/I/TpcphDr5
	 rlS7pCiFYKrpwnuIcZB0EOfP0X7eONWF22f2rb2acghoqW1ifP8KssZG91YRI3kJ6ahYG
	 I2XTEgCFr5XmzynWiuaOCbcfTREd8y0v+5mThuBQhHW2HVkD4Eujj08znw1VseAsv/QDD
	 X/+yy8XSbWTh1Y/acMiMVD7yTE5SmRM//TfSQEN8Pq29EoFdik+4wcDio2ZjG9xpHXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LipOM+iJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B844606A321
	for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 06:48:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LipOM+iJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6182C1F000DA;
	Sat, 26 Dec 2026 06:48:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798267735;
	bh=4u8ZixgX5ii+2XJTZlJmwqgvVRZLFyxjg0Y2gzGlghE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=LipOM+iJTt8+eXrhq/E012yo4IQKM0h9w0AMOlu4rjs2PEvjL+1sfjrWxJWiUcb/R
	 cltUrD5WkKdBu4Cw2HNy6WhkiVX1rOdJm7xOlh4NZui9FDLQPM1hf/BEn0xu4DpReL
	 KD/+uLKvDeAB8QWPreBcIc2wZKexcimXg1EvMpSgxLOMvTh9KnciXW+tAo1gOcpSIo
	 TJsQwPaSufkVazIR5f/zx2GaaRMi3jT6sh9/8Ck2S9NnACaOaTUXDxO1mBvv/B38A7
	 WF4bWhFnHfSgp1epzH7qFzdxutbq8hK+EAKqnmOJZh93jHz7gPmK6odD8HTeQXjkPK
	 PgP3zspcxdLlg==
Message-ID: <sashiko-outbox-288705@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 1/2] bpf: Expose expected_attach_type in
 bpf_prog_info
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhenzhong Wu" <jt26wzz@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261226063847.400359-2-jt26wzz@gmail.com>
References: <20261226063847.400359-1-jt26wzz@gmail.com>
 <20261226063847.400359-2-jt26wzz@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 06:48:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] bpf: missing explicit 32-bit tail padding in struct
  bpf_prog_info
--

commit f25e13f1f7a80fffa8c64ad0514285565deeb8fd
Author: Zhenzhong Wu <jt26wzz@gmail.com>

bpf: Expose expected_attach_type in bpf_prog_info

This commit adds expected_attach_type to struct bpf_prog_info, populates it
from prog->expected_attach_type in bpf_prog_get_info_by_fd(), and updates
the corresponding BPF selftests.

> diff --git a/include/uapi/linux/bpf.h b/include/uapi/linux/bpf.h
> index 4cc342c8163a1..d88261897f85d 100644
> --- a/include/uapi/linux/bpf.h
> +++ b/include/uapi/linux/bpf.h
> @@ -6919,6 +6919,7 @@ struct bpf_prog_info {
>  	__u32 attach_btf_obj_id;
>  	__u32 attach_btf_id;
>  	__u32 owner_prog_id; /* the program that has the code, see struct bpf_p=
rog_entry */
> +	__u32 expected_attach_type;
>  } __attribute__((aligned(8)));

[Severity: Low]
Should struct bpf_prog_info include an explicit __u32 :32; tail padding
field after expected_attach_type?

Because struct bpf_prog_info is aligned(8) and owner_prog_id ended on an
8-byte boundary, adding a single __u32 leaves 4 bytes of implicit tail
padding.  This triggers -Wpadded warnings in userspace code and obscures
the zero-checked tail slot, unlike struct bpf_map_info right below it.

Adding __u32 :32; after expected_attach_type in both
include/uapi/linux/bpf.h and tools/include/uapi/linux/bpf.h would keep the
tail padding explicit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226063847.4003=
59-1-jt26wzz@gmail.com?part=3D1
