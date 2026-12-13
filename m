Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198731;
	b=so5WGS6M2hJJe8Q6JM0k25vmUTacPjgdtzMhMEPp3dI8PhUV+jGj11PLf0HbolwBtElG
	 YOqXpO0TRMh+2qmrT3yWhvrLYQuV7BikKbVGxExw6CgUak3gpw9yaxXsmjr1JiIIT/6st
	 4FlHE8J6a4qIhBFZl2et2ujI99Aga3xX65tQZATASp9nLu7fUXfoL6OwJo6vpyVz93aWj
	 4c33J30yW/Rg2hwvBVW9Du86hT9f13iFwQO3ei2yZLAWT4J297PzWg4TzG7SKf9jufbUE
	 0m/6UxX9lPYXhgonbqEmazzA4AB8W+CJCslbCnl1KKF+gOgkN8uJNiQUI5/Db02vmZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198731;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=V7x57aryaY8uMyDjpEMRpl0QCb1JYTNYuPwSR6SYBCc=;
	b=24D5SBOaqz5EKGvV6fG2BrqAOqTIXblzJr81i4h1nQe/x/J4eIs96Iho9sjTl8TrAXrV
	 1Wap0runCwtcgV93uzVGWwmHO95xQTlzmHSTw7gO2W7Dr11/GykyQIf67gvOMBi4aldUG
	 HwTQUNd4DUSlpUyexyNtJgnQmwRrRV6HNml7OmY4/RLZpZwbIjbzDU49k2QakKXp3+rVO
	 HShSCURp5Qea7Ov4BxRGmmoIMKNi+Q5VFHF0kMMr4jIZ3VkPlHo3dGI+KIul5FH3Nna9q
	 hZ9NAbC6Pxru8Hb4c8gP1/BxDECUVJjR458tDEDoa/Bv2NAsOqqJIKo9xm7Q+Jll3EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L3xZFiau;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8DB6606A327;
	Sun, 13 Dec 2026 21:52:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L3xZFiau
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C5321F01562;
	Sun, 13 Dec 2026 21:52:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797198731;
	bh=V7x57aryaY8uMyDjpEMRpl0QCb1JYTNYuPwSR6SYBCc=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=L3xZFiaun1rXh93o6U6cohkLx5Fj9gqnJds5YtcHQ1dObjDkDLKUqNvPdrbzcGo4T
	 CuXZ+9QknTIog0IkCW++mCg3gjlZp8+FKEIJeJUhhVM2c4Da3R7de9MMm8mrI84ySy
	 8yiW/4Q1yW9zwezDygV1DZoV4KBz0lq5Ue0RlVmlVuPmESPn3XOKQolj1Q+a0iPS4t
	 gvAwHN7lCMDIKUkXa3k0MB6UEqO2vRumgN2l2QPF17Swh7HjKclGtEZ7nCtEh8Mf64
	 EYvzodN4SpTPzQgBI4vUnIdP53nA1pdmF/R/QCtvAXxydC9xqKkmh8hEa72rm62wN4
	 JwT3taSrD/B6Q==
Content-Type: multipart/mixed; boundary="===============0057123811874953808=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <019d19091822cd16059c9ee0bfbac4cb14ec04e1986e77858760bee02fc6c6a5@mail.kernel.org>
In-Reply-To: <20261213211334.3483437-9-razor@blackwall.org>
References: <20261213211334.3483437-9-razor@blackwall.org>
Subject: Re: [PATCH bpf-next v2 08/12] bpf: report XDP link attach type and mode
From: bot+bpf-ci@kernel.org
To: razor@blackwall.org,bpf@vger.kernel.org
Cc: ast@kernel.org,daniel@iogearbox.net,kuba@kernel.org,hawk@kernel.org,sdf@fomichev.me,memxor@gmail.com,mykolal@meta.com,willemb@google.com,pabeni@redhat.com,netdev@vger.kernel.org,razor@blackwall.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Sun, 13 Dec 2026 21:52:09 +0000 (UTC)

--===============0057123811874953808==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: report XDP link attach type and mode

TL;DR: Nit only: dev_xdp_mode_flags() in net/core/dev.c could move to dev.h
next to dev_xdp_mode(), so xdp_mprog_install() and xdp_mprog_reinstall() can
reuse it instead of open-coded ternaries.

> diff --git a/net/core/dev.c b/net/core/dev.c
> --- a/net/core/dev.c
> +++ b/net/core/dev.c

[ ... ]

> @@ -10920,32 +10920,54 @@ static void bpf_xdp_link_dealloc(struct bpf_link *link)
>  	kfree(xdp_link);
>  }
>  
> -static void bpf_xdp_link_show_fdinfo(const struct bpf_link *link,
> -				     struct seq_file *seq)
> +static u32 dev_xdp_mode_flags(enum bpf_xdp_mode mode)
> +{
> +	switch (mode) {
> +	case XDP_MODE_SKB:
> +		return XDP_FLAGS_SKB_MODE;
> +	case XDP_MODE_DRV:
> +		return XDP_FLAGS_DRV_MODE;
> +	default:
> +		return XDP_FLAGS_HW_MODE;
> +	}
> +}

This isn't a bug, but could dev_xdp_mode_flags() go in net/core/dev.h next
to dev_xdp_mode(), so that xdp_mprog_install() and xdp_mprog_reinstall()
can use it instead of their own open-coded ternaries?

  u32 flags = mode == XDP_MODE_SKB ? XDP_FLAGS_SKB_MODE : XDP_FLAGS_DRV_MODE;


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/49166308205
--===============0057123811874953808==--
