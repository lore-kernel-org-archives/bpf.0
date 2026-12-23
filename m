Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798005335;
	b=s//cowThn+oglzemwmyg4nET7LkusX8ndOCI4o25T4fz6nijSzzMOX5AJ6YfPAnHjPnP
	 SQBg1ge3s/48OBZJ0C2yQaosJDLH2KI22iIdKYs869gR8qy6XLIYmC0eUvkIFGfsjHcN4
	 Fkw0l3JoXqwSSH9pcqJggnbeCl49XmTAYNI9IW44z4eKUUZK4Kak4koVQK4wiDqOYAKHv
	 gVkR1N0gx8QfayKFS0hf1wBhDlSORRq1w3WOe+V97fOzyhCl4xDM9fVt5bcNLPf/uRR2G
	 Meto3T93qQ0YEdIuqVd/EQaNQIEiLkxuy5Y6N7e3hcLeYZVaZhR+vx1M4Ad2FRjovbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005335;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=a3wm1MvaQwPbtKHeRPaaWS1aesW2w5SMDy5wX/VNWIk=;
	b=fvZV2g5ESVXpN27ubkC6UFnUIvUiUiEvZvYvAumqr0GcfeT1u1uuDWeNJqKdvyy3tvyq
	 ESLkEboDBIpfW5Zf9iqe3rA4d7GOp2l+BoSN69fYREut9LPc17ddD6ZGH8z7k/SPQmfdm
	 mHLg5xSsnhR/EhjgUXPvmZD25rxU/U0AYfufftuIISoIrs7LEdpH0VKXZEUHu0Lo2NM7y
	 g5dhZ1sK8SZXUl2fpbi0gl3XYH/X3XZxwziEpIIWE/zG7FOmwXrIeVBfy3HN7f7c7ngP6
	 Ko9jvsF++MRaV8ICMuVrFcl4HAyVxEr91nMLeZ5sbyn9j2wCraqMrHT1nlI9szpCs+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NR/I+Eim";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6542E606A31A;
	Wed, 23 Dec 2026 05:55:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NR/I+Eim
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62B2C1F000D9;
	Wed, 23 Dec 2026 05:55:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798005334;
	bh=a3wm1MvaQwPbtKHeRPaaWS1aesW2w5SMDy5wX/VNWIk=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=NR/I+Eim61xSUIObcHjn1o+9CwoiUnPvcMUW6KNeUOB3UY8CGJDIoqUJuB6FdpdUi
	 co23KiCnx99Wr2EJFg0aj04ZBQXHbDFywAAgxls9w6CqOiddLFX07kwkok5NWNoqeQ
	 YJFROSkEup069JSE5ztCKcR80HaDg2JtXkKSeTe9ffE6/6R17uCR9ux0NQvVIJuwtA
	 JhoQ4oGYvLBEBFNwadaqxUxgIfkru1XHSWlcZpZYBVc7UBs3bz1gXHtLpw08hzAyJj
	 Eu36U2SzA3yMFuEv4lJMTUalxwSIQqzEsUhCBk93IWgIN2WdVDHqLPgwuRze3VjOw7
	 srCgVSTtSQ3OA==
Content-Type: multipart/mixed; boundary="===============1862267743081451192=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <ae75f9ed257e77243f7610240e907ec6ca48e5427e15c94994368a5976dbb70e@mail.kernel.org>
In-Reply-To: <c410627cf0cc5edbf372ab2c054f80f5e5148ce1.1798001241.git.jorgeekratos@gmail.com>
References: <c410627cf0cc5edbf372ab2c054f80f5e5148ce1.1798001241.git.jorgeekratos@gmail.com>
Subject: Re: [RFC PATCH bpf-next v2 5/6] bpf: Test helper fixups and instruction permissions
From: bot+bpf-ci@kernel.org
To: jorgeekratos@gmail.com,bpf@vger.kernel.org
Cc: linux-riscv@lists.infradead.org,linux-kselftest@vger.kernel.org,bjorn@kernel.org,pulehui@huawei.com,shuah@kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Wed, 23 Dec 2026 05:55:33 +0000 (UTC)

--===============1862267743081451192==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Test helper fixups and instruction permissions

TL;DR: Nits only: the kern_sys_bpf() prototype might fit better in
include/linux/bpf.h than bpf_verifier.h, and the changelog could explain why
it moved out of syscall.c.

> diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
> --- a/include/linux/bpf_verifier.h
> +++ b/include/linux/bpf_verifier.h

[ ... ]

> @@ -1914,6 +1914,7 @@ int bpf_patch_list_build(struct bpf_patch_list *pl, const struct bpf_prog *prog,
>  void bpf_patch_image_free(struct bpf_patch_image *img);
>  struct bpf_prog *bpf_patch_image_install(struct bpf_prog *prog, struct bpf_patch_image *img,
>  					 struct bpf_patch_list *pl);
> +int kern_sys_bpf(int cmd, union bpf_attr *attr, unsigned int size);
>  int __must_check bpf_prog_seal_insns(struct bpf_prog *prog);

This isn't a bug, but would include/linux/bpf.h, next to the other
syscall.c entry points such as bpf_prog_get() and bpf_map_get(), be a more
natural home for the kern_sys_bpf() prototype than the verifier header?

Could the changelog also mention why the prototype moved out of syscall.c?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/51256755395
--===============1862267743081451192==--
