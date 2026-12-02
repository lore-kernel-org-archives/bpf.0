Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796174030;
	b=W0rJMsRV/DLm2OkOTYXAPfwuFmyec0F0edBRJec7snXUx/bTATwB9nInbr0kBdVSnOWs
	 //tudX9w8a/Mn9N0FF7XAdizLsrV1d7KBAu/OiY9pfQ8swyMmAvmf6Iwz7pK8tnNRDep9
	 x+SLsomXuUWJwJi+3/DQk7sdK3WZvsUw+zLOrqCh7RnA5AqQJShWMNNokd+ObkOw4dc8T
	 w7OGxd4sh98mEgcdzJRqMtmj31pql/CiNkpzAnpm1qxCBezLUyth2bMJW/PAcC6smHv2T
	 T2B6xwoMqSvXEs8SwSNdHG5zeXMtB9KgrFy9ZmvMwvpCcQbvkW8D/W0teJP8f79bibA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796174030;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=5IzB7a1u9u/R/zVOsdM4WtkIAycwDasht5vWiOeMgUE=;
	b=H9FGA30Rbt9Q4lmBv3ODdsmFwcVWrCgOroOfo0B/rLHK7FrpG+zGpV5zhrRldnEe3g4E
	 H+ZjTh76HTd19b+n2ls+/bPIm0uvNHbU/Yqvav2pxxtRPcgW3Wa6PhaDsjmPkzivYSplf
	 yA6l54DWlrIGnR8KJv2gOjm5tNhacYgjOiOVvmlVNOpqwbim25iv72FwEDvkQ0ugUVgUM
	 KGsE+mJbFmDcVNbnNAQGY/RqZRr3712ELmhg5oQ/9kMsBLvFow0Ru8jZM96R+aJAgkI9w
	 meXrj3l1DqlWUzK+u00hRn3jyQ9O4wdC3ZYz2J5tplaTIk+lz3d1COPfrCixf0Annyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ac+Ke/Ne";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 271FB606A31A
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 01:13:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ac+Ke/Ne
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3E0B1F000C1;
	Wed,  2 Dec 2026 01:13:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796174030;
	bh=5IzB7a1u9u/R/zVOsdM4WtkIAycwDasht5vWiOeMgUE=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=Ac+Ke/Ne8YL2BNnN+K5QorZyJFFjTKipPMqQ9NbB+RDrYl2EIH+ME8R+BX39mmpbW
	 BwbjuMdcCy6T/9arKdYx/Tygw3U6TLPVDkr/7jedKd7XDIcb3i7d/R05kvGZgaUHf9
	 BsZKNxZSi02rhtms4doJovbW6Nm5Y3Gv2r2YIgYavdeKWXm5BzTZpzipduuZq50IYv
	 N44NvjDok01D84Z7oUCk0hjF/+UKHvQOIukmCD+jbFr9QBH4JrZh+8yiPHO4WNHti6
	 QCf3osp0aNH3zkukoPpmu7Nwkp3lx/eHWiR6kw4i1P9hNQ6p3NbtGfZvg+jQjuWlN9
	 MXafc7N6eBe3Q==
Content-Type: multipart/mixed; boundary="===============3853480950921411951=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <31a1ea9b19f7043aed9c609a8ceac7dec2eff81778bbe89c904a305b1455fb39@mail.kernel.org>
In-Reply-To: <20261202001639.2301557-4-alexei.starovoitov@gmail.com>
References: <20261202001639.2301557-4-alexei.starovoitov@gmail.com>
Subject: Re: [PATCH bpf-next 3/6] bpf: Take entries at BPF_PROG_LOAD
From: bot+bpf-ci@kernel.org
To: alexei.starovoitov@gmail.com,bpf@vger.kernel.org
Cc: daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Wed,  2 Dec 2026 01:13:48 +0000 (UTC)

--===============3853480950921411951==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Take entries at BPF_PROG_LOAD

TL;DR: Documentation nit in verifier.rst: the sentence on what an entry gets
from the owner is incomplete. It may mislead readers into thinking entries
inherit the owner's changes_pkt_data and might_sleep, which are per main
program.

> diff --git a/Documentation/bpf/verifier.rst b/Documentation/bpf/verifier.rst
> --- a/Documentation/bpf/verifier.rst
> +++ b/Documentation/bpf/verifier.rst

[ ... ]

> +``enter_main()`` makes ``env->prog`` answer for the attach point of the main
> +program. It swaps the attach type, ``sleepable`` and a range
> +of fields of ``struct bpf_prog_aux``. An entry gets what the verifier has found
> +from the owner, but for the part of the ctx that it reads. What a main program
> +calls is checked like this:

This isn't a bug, but is this sentence complete enough about what an entry
gets from the owner?

finish_entry() copies the max_ctx_offset..cgroup_storage group from the
owner, and then sets more than the ctx fields from the main program's own
values:

	memcpy(aux_fields(aux, max_ctx_offset), aux_fields(from, max_ctx_offset),
	       aux_fields_size(max_ctx_offset, cgroup_storage));
	aux->max_ctx_offset = sub->max_ctx_offset;
	aux->max_tp_access = sub->max_tp_access;
	aux->changes_pkt_data = sub->changes_pkt_data;
	aux->might_sleep = sub->might_sleep;
	aux->stack_depth = sub->stack_depth;
	aux->verified_insns = sub->insns_total;

changes_pkt_data and might_sleep are also per main program, and the attach
checks read them.  For example, check_attach_btf_id() takes
tgt_changes_pkt_data and tgt_might_sleep from aux->changes_pkt_data and
aux->might_sleep when the target is an entry (aux->func is NULL).
stack_depth is per entry too.

A reader who trusts the sentence could conclude that an entry carries the
owner's changes_pkt_data and might_sleep, i.e. the values for the whole
load.

Could the sentence list those fields, or say that what depends on the main
program (ctx reads, packet writes, sleeping, stack depth) belongs to the
entry?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46780056583
--===============3853480950921411951==--
