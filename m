Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424590;
	b=vIw+VAREuiV7Qkl8UMZBGkbHu7aaEywrW+1WRND4WTen0CLLlf4PFGr5f4+CpgGjkYZF
	 eeVDFIh7tELi5r8GZUjDeiXREaqo/VGxEfy+16rTwjEE4RhUfYv5G65+q7bLSNRGH3Kx0
	 CUpipxMQscHhruvF68MOtsT3odweK6zqQWjPZKzc/XxcXuKHufmhX/Wfueh1kR+clSDup
	 LUNH5MuzNl54iToNvlTSZ3GRkTVUl76g6vLF87nqkd6VOJnXj9FhTdiH+rc2KrbmWCqgV
	 jYZ1wo0Did1fzJfjmc65m9KmrbE3LfpY8QySe9PhaioaI3R6SwSN5rpEZFn0B99OmNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424590;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=hgZOEu+jW+egLQ1aWUaRIhSOKpdGZaKl8jDlcRM+yso=;
	b=uDS5nNP2s5DyUkHdLErIHQlYvgII6W9hQwBohAhz2o/7srQQ64Hm6/P2Tb1bEFSAJQ0t
	 4UlBes3buvK+zknf2nYG1CrEROK4Y253dEHuIeTiFWjvhgVHmbLFfS+rp4WWZirSTQDA3
	 CZ67o/zl0fMXZrHkjZ3eVSW2tg0WjHWTKraocOg2UEd6mQXmrOV2xyenVRF5pU6udcbRe
	 Tq7zK/IdMe/6+k/sPI7cnG/4RDUuPegIB2RLHGZsvE+cAEG25SiSZLAIW5cjIIAbJaOA1
	 weAlPO1KGs7auCVSAjuZ7dy1aoHsM7h5tpaO3beJJr6UFkg8O9yIXAvV5FXxzhi4u/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BF4zvCYe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 037DF606A31D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 12:36:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BF4zvCYe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8C251F00936;
	Wed, 16 Dec 2026 12:36:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797424589;
	bh=hgZOEu+jW+egLQ1aWUaRIhSOKpdGZaKl8jDlcRM+yso=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=BF4zvCYeKEokGV6fZXcDoJ1m/wULdvXeOCx+MoXj2YpRxFzQEq5OHLXnk1ADtMnwk
	 +80pg8fDxLJ16B7pZfelae7xzD2PSsoFudeoPn5sYn/bgj2X2Nss+yFc0PZFYKTnlN
	 b9wk3TIMPGY8ODZ3niI1q8D0qTOyA7vdvAGUlP7hQG+nIKmaMoS+UqZPf65bS6wqZ1
	 up7yoFuxi+gvW+ydaKcJjGdOrxZaflTCMJHe9GXsG6IlYp2dTaReF/v62i3quGs7P5
	 8YmP70u670LhTrovHIIjVdQhW3JFQWfUxwp2V330N1rbYlc7qKi6BScPelnpmLY0MA
	 H4PsxlGgHazVw==
Content-Type: multipart/mixed; boundary="===============8879151040079208845=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <eb7f45b30555d93b4922ee2233eb3a8bb2946216e2cab610c4f3effe5594051b@mail.kernel.org>
In-Reply-To: <20261216120606.15089-1-a.s.protopopov@gmail.com>
References: <20261216120606.15089-1-a.s.protopopov@gmail.com>
Subject: Re: [PATCH bpf-next 1/2] libbpf: Do not merge FUNCs of split BTF into base BTF
From: bot+bpf-ci@kernel.org
To: a.s.protopopov@gmail.com,bpf@vger.kernel.org,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,john.fastabend@gmail.com,alan.maguire@oracle.com
Cc: a.s.protopopov@gmail.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Wed, 16 Dec 2026 12:36:27 +0000 (UTC)

--===============8879151040079208845==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> libbpf: Do not merge FUNCs of split BTF into base BTF

TL;DR:
- Possible incomplete fix: libbpf attach lookup may still pass the vmlinux
  FUNC id, so fmod_ret on module functions may still fail as "not modifiable"
- Fix may also depend on pahole rebuilt against this libbpf

> diff --git a/tools/lib/bpf/btf.c b/tools/lib/bpf/btf.c
> --- a/tools/lib/bpf/btf.c
> +++ b/tools/lib/bpf/btf.c

[ ... ]

> @@ -4939,12 +4942,17 @@ static int btf_dedup_prep(struct btf_dedup *d)
>  		case BTF_KIND_LOCSEC:
>  			/* VAR DATASEC and LOCSEC are never hash/deduplicated */
>  			continue;
> +		case BTF_KIND_FUNC:
> +			/* A FUNC of split BTF can't resolve to one which isn't hashed */
> +			if (!d->merge_base_funcs)
> +				continue;
> +			h = btf_hash_common(t);
> +			break;

The commit message says a module FUNC that duplicates a vmlinux FUNC is
never modifiable, and that keeping the FUNC in split BTF fixes this.  Does
the attach path still pass the vmlinux FUNC id?

In libbpf, find_kernel_btf_id() loads the module BTF as split over vmlinux
and calls find_attach_btf_id(mod->btf, ...), which reaches
btf__find_by_name_kind():

    __s32 btf__find_by_name_kind(const struct btf *btf, const char *type_name, __u32 kind)
    {
            return btf_find_by_name_kind(btf, 1, type_name, kind);
    }

With start_id 1 below btf->start_id, btf_find_by_name_kind() searches
base_btf first, so it returns the vmlinux FUNC id.  libbpf then passes
attach_btf_obj_fd = module fd together with that base id.

On the kernel side, bpf_check_attach_target() calls btf_find_func_tag_value(btf,
btf_id, "bpf_fmodret_retval:") for BPF_MODIFY_RETURN, which only matches tags
whose type is the id it was given:

    if (t->type == func_id && btf_type_is_decl_tag(t))
            return name + len;

fmodret_tag() in resolve_btfids tags only the split FUNCs.  With this patch
the split FUNC is no longer remapped to the base id, so the tag points at the
split id while libbpf passes the base id.  Wouldn't btf_find_func_tag_value()
return NULL and SEC("fmod_ret/<mod>:<func>") still fail with "<func>() is not
modifiable"?

Neither this commit nor the following selftest commit changes the libbpf
attach lookup or exercises the attach path.  Is a change such as preferring
btf__find_by_name_kind_own() for module BTF needed as well?

There is also a build-side question.  In scripts/gen-btf.sh, gen_btf_data()
runs pahole -J --btf_base before resolve_btfids, and pahole dedups the split
BTF with the libbpf it was built against.  If that libbpf lacks this change,
the module FUNC is already merged into the vmlinux one before fmodret_tag()
runs.  Does the fix depend on a pahole rebuilt against this libbpf, and if so,
should the commit message say so?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/49792902469
--===============8879151040079208845==--
