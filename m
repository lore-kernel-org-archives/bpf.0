Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796320461;
	b=yXHKXOIBdgkDRscPUOkCP3kUINLVg0DQgSgoFiLorZcvOHNIReCLmhXcJC8+3gzrvQaR
	 Naj1Y68HSOyed0eYLos50GvqzoRku4Bs5dt7Jv8emixEpRngDiqR0u2gjntxpDbZl8yFL
	 FoVtjfUUsXXPMX+44En0ab0E/SvrLKHb7EJcGxvJZP4Z4k1mEBohcQcvFIsnJvoQgjJtu
	 YcPXW25Y1Oy+7K1AfXY8mBS/KNSYXkONs6vv+ygdrd+MM0rXugv6hOEyP4CTnG9QOU1Ia
	 Cv1jEhJLCOo513FUFA8z92xsremN/Hr0LGzcE7sg8O2ndM4wF0Z70KD7uZtGRI+97SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796320461;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=V3dj2vGYlxQrnyAxGC0aIn1NLRjDII8l2s923t1Oevk=;
	b=xPUKECknw7sQkDflOSA4rAN+dyQv8KYGqqJZUNo8W2X2WXv8IOySpOHWfbysIJ3lACpA
	 Uqzk4tG6UP3fDIowHZ90y7BPh+jMEPgHSRY9C7yQXwCkhon4SiHkIqqEOfo2wqbqxjniS
	 NAEXyzhFW6iPl8YFVSfH6swBPcH9DTS9+DCLauQ7x0sC3SojQ8G1gG1AT4IjhCsbAduUU
	 7hjAbyCWN5fgROn5uzYM8/GgARitacu+RfBsJ0iHTpgwtbf9U50THEmX0HqQcv9yGkGzP
	 7BRZDZ9XpqgyTUEFqMiuT+nIFBB1jNmbMTx+yxrMnA1HKJ4tZ9iFt+/j4298svC+2eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nh00XVVo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D06CB606A322
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 17:54:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nh00XVVo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C4571F00893;
	Thu,  3 Dec 2026 17:54:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796320461;
	bh=V3dj2vGYlxQrnyAxGC0aIn1NLRjDII8l2s923t1Oevk=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=Nh00XVVoBzlCK7EJ5DNKiayo5PXhwLwutBwKlfp4FXMZVOv5SO/dG+McFowRijyKy
	 BmlU3kwLaBgp0g3iWWGoZFeoERP4sMsauV83e63YsDOXqozto9wdbSL6qbIyIP0lis
	 e4Tk9QuI7yxPVUPP24/5JNeSDe4XBxY6wF4efL9GOexLJeI39MJHBl9hFk6UT4sVuT
	 378hOuRAPXjviFBIdd3De+mHmbras6Q2bg/s+CQ5m40HPPFtQRjkFgciXtBK7ONryJ
	 tmMqp5/1o3C0XkZiCCfISoHnbuQfdRGSAAiqrhc6aylbY996cSGvtiGyCj1jOmRH3a
	 nDQ649bM9ZBCw==
Content-Type: multipart/mixed; boundary="===============4048342031415141890=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <2a79164067bf675419b3a609aad97acfb2726d4ad423de8c22e3932fed576090@mail.kernel.org>
In-Reply-To: <20261203172617.1137735-2-a.s.protopopov@gmail.com>
References: <20261203172617.1137735-2-a.s.protopopov@gmail.com>
Subject: Re: [PATCH v1 bpf-next 1/4] bpf: Refuse the vmlinux prototype for a module function
From: bot+bpf-ci@kernel.org
To: a.s.protopopov@gmail.com,bpf@vger.kernel.org,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,john.fastabend@gmail.com,vmalik@redhat.com
Cc: a.s.protopopov@gmail.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Thu,  3 Dec 2026 17:54:19 +0000 (UTC)

--===============4048342031415141890==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Refuse the vmlinux prototype for a module function

TL;DR:
- Fixes: tag may point at the wrong commit; backports to stable kernels
  without the mismatch could break loads that worked
- New -EINVAL refusal in bpf_prog_alloc_attr() gives no verifier log, so users
  of older libbpf can't tell why loads now fail

> bpf: Refuse the vmlinux prototype for a module function
>
> A program can be loaded with the BTF of a module and the ID of a
> vmlinux function. It then attaches to the function of the same name
> in the module, but with the prototype of the vmlinux one. When the
> two prototypes differ, the program reads the arguments as wrong
> types. And if the module function takes more arguments, the
> trampoline doesn't save them, so the BPF programs can clobber them.
> Refuse the ID of a vmlinux function with the BTF of a module when
> the module has its own function of that name, which might have
> another prototype. A module function of the same prototype usually
> has no ID of its own, as the dedup of BTF merges it into the vmlinux
> one, and is still attached to with the vmlinux ID.
> Fixes: 290248a5b7d8 ("bpf: Allow to specify kernel module BTFs when attaching BPF programs")
> Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>

Is the Fixes: tag pointing at the right commit?

At 290248a5b7d8, bpf_check_attach_target() resolved the address with the
global lookup:

    addr = kallsyms_lookup_name(tname);

kallsyms_lookup_name() searches vmlinux first and only then calls
module_kallsyms_lookup_name().  A module BTF fd paired with the vmlinux
FUNC id of a shadowed name therefore resolved to the vmlinux function, and
the vmlinux prototype matched it.

The prototype mismatch, where the module function gets the vmlinux
prototype, came with 31bf1dbccfb0 ("bpf: Fix attaching
fentry/fexit/fmod_ret/lsm to modules").  That commit replaced the global
lookup with the per-module one that is still in the tree:

    if (btf_is_module(btf)) {
        mod = btf_try_get_module(btf);
        if (mod)
            addr = find_kallsyms_symbol_value(mod, tname);

Stable kernels that have 290248a5b7d8 (v5.11+) but not 31bf1dbccfb0
(v6.4+) would get this backport even though the mismatch does not happen
there, and loads that worked on those kernels would start failing with
-EINVAL.

Should the tag be:

  Fixes: 31bf1dbccfb0 ("bpf: Fix attaching fentry/fexit/fmod_ret/lsm to modules")

No later commit in the series (0a1bd37aaae5, 06ce2ee959a3, 017fed259061)
changes this tag.

> diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
> index b9cd3d50dee5..e0a04f64f2b1 100644
> --- a/kernel/bpf/syscall.c
> +++ b/kernel/bpf/syscall.c

[ ... ]

> @@ -3069,6 +3069,20 @@ static struct bpf_prog *bpf_prog_alloc_attr(union bpf_attr *attr, bpfptr_t uattr
>  					goto put_token;
>  				}
>  			}
> +			/*
> +			 * The target is looked up by name in the module, so a vmlinux
> +			 * function might have the wrong prototype for it. Take it only
> +			 * if the module has no function of its own of that name: the
> +			 * dedup of BTF merges a module function into the vmlinux one
> +			 * of the same prototype.
> +			 */
> +			if (btf_is_module(attach_btf) &&
> +			    btf_is_base_func(attach_btf, attach_btf_id) &&
> +			    btf_has_own_func(attach_btf, attach_btf_id)) {
> +				btf_put(attach_btf);
> +				err = -EINVAL;
> +				goto put_token;
> +			}

Can this refusal leave users of existing libbpf with no way to tell what
went wrong?

For SEC("fentry/mod:func"), libbpf's find_kernel_btf_id() calls
find_attach_btf_id(mod->btf, ...), which goes through
find_btf_by_prefix_kind() to btf__find_by_name_kind().  That searches the
vmlinux base first, so libbpf releases before 06ce2ee959a3 ("libbpf: Look
up the functions of a module first") pass the vmlinux FUNC id together with
mod->fd.  Such programs loaded before this patch.  Now they get -EINVAL
from bpf_prog_alloc_attr(), which takes no log and runs before
bpf_check(&prog, attr, uattr, attr_log) sets up the verifier log, so the
log is empty.

The refusal is also not limited to prototypes that really differ.  libbpf's
dedup compares FUNC_PROTO parameter names (btf_equal_fnproto()), so a
module function whose prototype differs from the vmlinux one only in
parameter names also keeps its own FUNC and is refused.  The multi-link
patch later in the series (0a1bd37aaae5) logs the same condition with:

    bpf_log(log, "Cannot attach to vmlinux target %u:%s with the BTF of a module.\n", ...)

bpf_check_attach_target() already resolves the module address by name
(find_kallsyms_symbol_value(mod, tname)) and has a verifier log.  Could the
check go in its btf_is_module(btf) branch, or otherwise report a message,
so users of existing libbpf can tell why a program that loaded before is
now rejected?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47163865052
--===============4048342031415141890==--
