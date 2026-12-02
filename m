Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796250059;
	b=u3gGj6kRJmhMCkNo8ao5fsRi/hPZgeMEYCBeazyVl8oauYpzkh/SheUGgfrb+wAcMs9s
	 Pv/KOkGitPyejGLf0+1NCPI4nLx2K+IcsveIDeDtZgUOB7JMVZ+/Pm2n8c0eVspQOQGAd
	 DENTSSJshYY/L+FfN8Q5EUZygMlv9nb74/PFz14Wn7apbi9oVslfubJJNa+VmrmaKE9y7
	 O9c/KU+l1Z1WOEYRqafAYxnt8EDocoqaVBuXU4iP5dZ2dFvuGLiRR5G+RKAdHOHvXklu3
	 ikULTbBgGSxMDTjTnjcb+SYObZcZcZs3fzIlk3Yon7N1upjk2GZpRGfS9vmJfYv9NPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796250059;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=NmYYTKErtym1/DGmh2gkkZQmh6fexUX2cILxG5WKcoo=;
	b=n6r1OvK6k0SHunN5WdOaGtZ5pzRoEmahL21QJpNLJokNCPXE0mXz7CQTPny4tcfYlgwL
	 sR8JDigElwmoaKHLgrWntqxlXt7M0NKQRzYHioZqfGwiK9NOhWwE0+idSvzACA57mrdOb
	 i90meB1Fvxk80df0O8cK1Urk0IZtHZxsNgM1ruxeQOsXqQfIqNzhC1IbvEWhU9drtZtxP
	 NsnP9Pv8BHxQz7JYrH2vfR8nbl8zhyEI4M5IlA6pMzCiRJMPMAPPzBiES8hJX6ASXdYWi
	 N8cgk5UUleFqz0aEubYZgKH255y+s0u4ve9vwLCC++WeGosJ7eBUgxsfu/Ekh7eMKYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P7eh7AfQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CED41606A322
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 22:20:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P7eh7AfQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33DF71F00893;
	Wed,  2 Dec 2026 22:20:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796250059;
	bh=NmYYTKErtym1/DGmh2gkkZQmh6fexUX2cILxG5WKcoo=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=P7eh7AfQNuFFx3rsDQ3xPu8+7XFwf8TZHU0rjDfa7X2akdiNATt5elgExbit2f1WT
	 Roo6mvYy9Z4/fdiqMFXl6InbSe9bz/9pyeqnlmQigF7EySz0BTzJXGh+rFNeLPH3av
	 rTyMUiVdlIhpb8WEkfwrBIWHksryyGKtvh9qnvO/c0AeXNTtawJ7TkLChRIMCjqXfq
	 CzO3ZU25A4O7YZw8U/gL5/Z2WeF7inZSAY3HzJopHGt6D6YuHU3bk1i0QA66ct27bc
	 ObVwuUlDp8UOqhoIIJ4o/yx7JJsYZ6Mz0jy7GhqxDOAPP5AZghXiEgrrLlbV2JLBPg
	 9uyrWHfjjnVQw==
Content-Type: multipart/mixed; boundary="===============7775530476085815046=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <562a3fdc2164ffe8332337a116c22c43130743fd54db53fd989a4aa322a43038@mail.kernel.org>
In-Reply-To: <20261202212743.647706-5-alexei.starovoitov@gmail.com>
References: <20261202212743.647706-5-alexei.starovoitov@gmail.com>
Subject: Re: [PATCH v2 bpf-next 4/7] bpf: Take entries at BPF_PROG_LOAD
From: bot+bpf-ci@kernel.org
To: alexei.starovoitov@gmail.com,bpf@vger.kernel.org
Cc: daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Wed,  2 Dec 2026 22:20:58 +0000 (UTC)

--===============7775530476085815046==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Take entries at BPF_PROG_LOAD

TL;DR: Nit: the new bpf_map_owner::async_cb field in include/linux/bpf.h
appears unused, since nothing seems to set or compare it. Was it only meant
for struct bpf_prog_aux?

> diff --git a/include/linux/bpf.h b/include/linux/bpf.h
> --- a/include/linux/bpf.h
> +++ b/include/linux/bpf.h

[ ... ]

> @@ -295,6 +295,7 @@ struct bpf_map_owner {
>  	enum bpf_prog_type type;
>  	bool jited;
>  	bool xdp_has_frags;
> +	bool async_cb;
>  	bool has_prologue;
>  	bool sleepable;
>  	u64 storage_cookie[MAX_BPF_CGROUP_STORAGE_TYPE];

This isn't a bug, but is bpf_map_owner::async_cb meant to be set and compared
in __bpf_prog_map_compatible()?

Nothing in the series seems to read or write map->owner->async_cb (or
map->owner->has_prologue), and only the bpf_prog_aux copy is used, by
find_from_stack_cb().  Did this field only need adding to struct
bpf_prog_aux?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46979206999
--===============7775530476085815046==--
