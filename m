Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497582;
	b=JBieYglHnZkVjBzzU2wBEKTht5vPbr3mD7/KJ1n7sinnAbz5OsKAwF7e5npu5vAn0jNY
	 jTHfWZ12Cb/iCVRBpGIZr5d4SICW2WE3MTZDZBjPyBkD9GbsoPVRx79xY+24B/v+f4nYS
	 I3KiXQq1XIbKBzYb3AHHcWfLC04HhPlDm/j+nuczbll9K+8yBbc16dZSKBXtQ7GnyO9Xt
	 MdN3YZl7rj3djU8i4+no0lVbgDscfNPGZk+n3aRZM1RsXvYm/otwh8xOmsnCnC7OxcFIU
	 LumBmvkz4+OITuFSzfl1XChOqXNFupg2umNFFthZ2lI5/tqSrfRX7Kf5QnP1sxKPc0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497582;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NlGLB4HNQ1sjPfZytWCqcaGUDcULrU+YXK68jQX4MJg=;
	b=CPDQAryLFDEs+hWBmTE6gtBKbXZi18TLGy0GDPjLkaepcQgmSee+1RFbkL2kwUwMYFLl
	 u3Ke4X4vDi/jRfg9x9QC0ZTdGTvX/CCvU6djh4slUnF8ooREEuxM8F2iosTVcq2mFnqH6
	 IS2li/cb8LxRZUDENIMvyR32jJcCwXjU6/8iNPI6BMUU/RNv5pEeaa/RMBhqdIkQRsOez
	 /bvXAgjEsGECnf/p7O/EZDfOeyXjQkR3K23Y2cwH31aVikZpD6LibQ13uJ1YnL3jaSa+L
	 uv134HPP1+alfYzUgN0EZCiDasHlCPcJl5/ctRWYKAdoDLrZJ/4Gb1crsHFzTwaJv/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mis2uMGN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D9CC606A33F;
	Thu, 17 Dec 2026 08:53:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mis2uMGN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C63F1F00936;
	Thu, 17 Dec 2026 08:53:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797497582;
	bh=NlGLB4HNQ1sjPfZytWCqcaGUDcULrU+YXK68jQX4MJg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mis2uMGNgIZ4OLsyp/gtyumq/xWCC+sCBHBUacp2uSxN/FcFqFbVuC4DQirDHgXCB
	 IKsjmof/L/YK0L8OFPUvHW7SPaYzX1ZnzgH2RzBfuyhGwWO3IfCxOU12PkrhRXqj8t
	 tvR6jPHzcOQXVNo2fTPvcqeVYYVaz4dJd4wMoF7sX+GK0y+cVyLiQN1mlqOYBlRQfV
	 Pp5IqisPR04+hdLhchKzEoXgoVkyjgLHe/NjUaZJgg68GlotJ6ZhXjSVTzsidp3C2g
	 Z8+hKlnsuETm+7jLfdO3zfS5as8Ugv/CxVUnWnlyZ5VIpj/yqQaimWCqc04o9KGvA5
	 0wHZGgRCBitiw==
Message-ID: <sashiko-outbox-274829@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v2 3/3] bpf: Add CONFIG_DEBUG_INFO_BTF_GLOBAL
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stephen Brennan" <stephen.s.brennan@oracle.com>, bpf@vger.kernel.org, linux-kbuild@vger.kernel.org, linux-modules@vger.kernel.org
Cc: "Aaron Tomlin" <atomlin@atomlin.com>, "Alan Maguire" <almagui@kernel.org>, "Alexei
 Starovoitov" <ast@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>, "Andrii
 Nakryiko" <andrii@kernel.org>, "Arnd Bergmann" <arnd@arndb.de>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "Daniel Gomez" <da.gomez@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Luis Chamberlain" <mcgrof@kernel.org>, "Martin
 KaFai Lau" <martin.lau@linux.dev>, "Nathan Chancellor" <nathan@kernel.org>, "Nicolas
 Schier" <nsc@kernel.org>, "Omar Sandoval" <osandov@osandov.com>, "Petr
 Pavlu" <petr.pavlu@suse.com>, "Sami Tolvanen" <samitolvanen@google.com>, "Shuah
 Khan" <shuah@kernel.org>, "Song Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>
In-Reply-To: <20261217083203.680771-4-stephen.s.brennan@oracle.com>
References: <20261217083203.680771-1-stephen.s.brennan@oracle.com>
 <20261217083203.680771-4-stephen.s.brennan@oracle.com>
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
Date: Thu, 17 Dec 2026 08:53:00 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] bpf: unscoped kallsyms lookup in check_pseudo_btf_id() causes
  module UAF
- [High] bpf: ambiguous global BTF VARs cause OOB read and type
  confusion
- [High] bpf: __check_pseudo_btf_id() allows unprotected reads of freed
  __initdata
- [Medium] bpf: global BTF VARs shadow ksym lookups in libbpf and
  bpf_find_btf_id()
--

commit 0a2230c431ef55c0d5e4d979e00c537c20c9c717
Author: Stephen Brennan <stephen.s.brennan@oracle.com>

bpf: Add CONFIG_DEBUG_INFO_BTF_GLOBAL

This commit adds CONFIG_DEBUG_INFO_BTF_GLOBAL and passes
--btf_features=3Dglobal_var to pahole so main BTF includes VAR entries for =
all
global variables in vmlinux and modules.

[ ... ]

> diff --git a/scripts/Makefile.btf b/scripts/Makefile.btf
> index 3b35a84f392a7..c42155719360f 100644
> --- a/scripts/Makefile.btf
> +++ b/scripts/Makefile.btf
> @@ -18,6 +18,8 @@ pahole-flags-$(call test-ge, $(pahole-ver), 126)  =3D -=
j$(JOBS) --btf_features=3Denc
> =20
>  pahole-flags-$(call test-ge, $(pahole-ver), 131) +=3D --btf_features=3Dl=
ayout
> =20
> +pahole-flags-$(CONFIG_DEBUG_INFO_BTF_GLOBAL) +=3D --btf_features=3Dgloba=
l_var
> +
>  endif
> =20
>  pahole-flags-y						+=3D --lang_exclude=3Drust

[Severity: High]
Can emitting all module globals into main BTF cause a use-after-free in
check_pseudo_btf_id()?

With --btf_features=3Dglobal_var, modules emit BTF_KIND_VAR entries for sta=
tic
and __initdata variables.  __check_pseudo_btf_id() resolves the bare name v=
ia
kallsyms_lookup_name() -> __module_kallsyms_lookup_name(), while
__add_used_btf() only pins the module owning btf_fd via btf_try_get_module(=
).

__module_kallsyms_lookup_name() walks the global modules list (newest first)
and only skips MODULE_STATE_UNFORMED.  If Module A and Module B share a
variable name and Module B appears earlier, loading via Module A's btf_fd
patches Module B's address while only pinning Module A.

Unloading Module B then frees its vmalloc memory while the BPF program holds
an unprotected PTR_TO_MEM | MEM_RDONLY pointer, causing a use-after-free and
kernel oops.  The same lookup can also match a MODULE_STATE_GOING module or=
 a
MODULE_STATE_COMING module's __initdata before do_init_module() frees it.

[Severity: High]
Does exposing duplicate static variables in main BTF allow out-of-bounds re=
ads
and type confusion in __check_pseudo_btf_id()?

--btf_features=3Dglobal_var emits homonymous static variables (such as ops[=
] in
kernel/trace/trace_events_filter.c and struct ops in net/ipv6/calipso.c).
__check_pseudo_btf_id() resolves the bare name via kallsyms_lookup_name()
without checking uniqueness, binding the first match to the chosen VAR's ty=
pe.

For non-struct VARs, the verifier assigns PTR_TO_MEM | MEM_RDONLY with
mem_size from the chosen VAR.  Because bpf_may_fault_on_deref() is false for
PTR_TO_MEM | MEM_RDONLY, pairing a larger VAR with a smaller homonymous sym=
bol
allows unprotected out-of-bounds kernel reads or a page fault.

For struct VARs, __check_pseudo_btf_id() assigns plain PTR_TO_BTF_ID without
PTR_UNTRUSTED, which btf_ptr_types accepts for helpers taking
ARG_PTR_TO_BTF_ID without PTR_TRUSTED (such as bpf_task_storage_get()),
allowing type confusion on an unrelated kernel symbol.

[Severity: High]
Will __check_pseudo_btf_id() allow unprotected reads of freed __initdata
globals?

--btf_features=3Dglobal_var emits BTF_KIND_VAR entries for __initdata globa=
ls
(such as boot_command_line in init/main.c), which stay in kallsyms under
CONFIG_KALLSYMS_ALL=3Dy.  __check_pseudo_btf_id() resolves them without
rejecting [__init_begin, __init_end) and assigns PTR_TO_MEM | MEM_RDONLY.

Because bpf_may_fault_on_deref() is false for PTR_TO_MEM | MEM_RDONLY, loads
are not rewritten to BPF_PROBE_MEM.  Reading such a variable after
free_initmem() causes an unhandled kernel page fault where initmem is unmap=
ped
(such as arm64 via vunmap_range()), or a use-after-free read otherwise.

[Severity: Medium]
Could static file-scope variables in vmlinux BTF shadow ksym lookups in lib=
bpf
and bpf_find_btf_id()?

find_ksym_btf_id() -> btf_find_by_name_kind() and bpf_find_btf_id() both
search vmlinux BTF first, returning the first matching BTF_KIND_VAR without
filtering BTF_VAR_STATIC or checking .data..percpu membership, and only che=
ck
module BTFs on -ENOENT.

Any static variable in vmlinux sharing a name with a later vmlinux per-CPU
variable or a module variable now shadows it, causing
bpf_object__resolve_ksym_var_btf_id() to fail with -EINVAL on a type mismat=
ch
or misbind as PTR_TO_MEM | MEM_RDONLY instead of PTR_TO_BTF_ID | MEM_PERCPU.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217083203.6807=
71-1-stephen.s.brennan@oracle.com?part=3D3
