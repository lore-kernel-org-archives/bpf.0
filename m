Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674101;
	b=NgGgKX6LzDuiNEz9DOaJuXAlHP32ZpHVXR+h1hE+LfiPT+rVg1AsJ0ywW19frPtA/a9e
	 3bFFCFSlHyeJG3l8gDFcH09DC7cK/qiqz9Ilb51uWVo5Rv4ILpyyw4T1xaBxqwXTRPhTG
	 BerUcj10ruyDna49v/6/BvQS7arTqV589UbkeJV/piC73kfUe4p1z6yuQdBwy0kKNmpb9
	 GqK+6xOXKW+kcvpV8O2oCResbzAfhH86jdS54nDZjtesdzvVqUK7Yv1wraus1K8rQMDeS
	 +N0N6XcpNYjTGEz1lxLFhuhh4iAoy3pe64oBjwd/jfs7qTNziq1vrqfiakuJapgeXFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674101;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=5k+OxQrh6JtT3KC/zG8foMHc5scm0j0d1qi5I2vhPY0=;
	b=1ai6L5ApD8Y0ZBQEGzmUQArZeFQ0pdyivdhIDyRQtxZGLNPnbjZKsc7hEB3bOYhfEc+g
	 Ajpaiz/D5lF+KPLi+0Gc4/kXHBg1TOBm/8CiDIT7kdj/CGw6NKUKB5Z2I8yEVwnpkXnCu
	 xwAF+cPi2KenpwDAWLI1YEiVeS9aknWMixYAtM8IQlGCcHfsga9WbkhwuZQAKsirURhmb
	 4BvMoJ08Yceo1HytxFQfa7RUyf5V0PUqB23CC+l39/MLjAbSQMSicoGp+Bkm31AYFTP78
	 C3xX4oxPBtXKIJhscyIUS5lA92VX0+0H+LS1vtTanjZVc7d71XeURdmFpo1cEGWBGrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lr9zzd4k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4F19606A31C;
	Mon,  7 Dec 2026 20:08:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lr9zzd4k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79A111F00A13;
	Mon,  7 Dec 2026 20:08:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796674101;
	bh=5k+OxQrh6JtT3KC/zG8foMHc5scm0j0d1qi5I2vhPY0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Lr9zzd4k/ToNR+90nwdr20wl0HQbNUlvEkVwrKhWK4B7Hlxsmf0P5IyJUY7zfMZ24
	 rQ5+txwpMw+ePTlr8B07dfutVy61Q01QhOXff4Rqu0QqrUm256V/PKy+t2DQlNGwQo
	 8/z/3NQ+lJBFkAY2OZxe3H8bBmM18GqB87RekYpsyILHY8qVBqTGmfaxKPsGcigSV1
	 KCbX6JvEaSAKBt3B0zIQCsd6JUpdGEfr6g9gTuuELTEDDXReYO+ubdn7RcDeqbi3tP
	 YIOutRoxko6LpYhOkBMuD8vEGoPOhvqnTP3VvusvbrtzuUuSgGoD7sGcwSWvD9xJvJ
	 kPGzAXQlwCY7g==
Message-ID: <sashiko-outbox-254975@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v3] percpu: do not put btf_type_tag on per-cpu
 variable declarations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vineet Gupta" <vineet.gupta@linux.dev>, ast@kernel.org, andrii@kernel.org, daniel@iogearbox.net, bpf@vger.kernel.org
Cc: dennis@kernel.org, tj@kernel.org, cl@gentwo.org, linux-mm@kvack.org, akpm@linux-foundation.org, chris@chrisdown.name, acme@kernel.org, yonghong.song@linux.dev, eddyz87@gmail.com, martin.lau@linux.dev, nathan@kernel.org, nsc@kernel.org, linux-kbuild@vger.kernel.org, ndesaulniers@google.com, morbo@google.com, justinstitt@google.com
In-Reply-To: <20261207192655.247988-1-vineet.gupta@linux.dev>
References: <20261207192655.247988-1-vineet.gupta@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 20:08:19 +0000
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] percpu: missing Fixes trailer for commit 9216c9162378
--

commit 2d0a97d09df486ff2765c2d9c7dd9d96617fe41c
Author: Vineet Gupta <vineet.gupta@linux.dev>

> percpu: do not put btf_type_tag on per-cpu variable declarations
>
> __percpu carries BTF_TYPE_TAG(percpu), which records that a pointer
> points to per-cpu memory. __PCPU_ATTRS() applies __percpu to the per-cpu
> variable itself, so DECLARE_PER_CPU() and DEFINE_PER_CPU() put the tag in
> declaration specifier position on the variable's own type.
>
> arch/x86/include/asm/processor.h has
>
>         DECLARE_PER_CPU_READ_MOSTLY(struct cpuinfo_x86, cpu_info);
>
> which an x86 defconfig preprocesses to
>
>         extern __seg_gs __attribute__((btf_type_tag("percpu")))
>         __attribute__((section(".data..percpu" "..read_mostly")))
>         __typeof__(struct cpuinfo_x86) cpu_info;
>
> and GCC warns:
>
>         processor.h:232:36: warning: ignoring attributes applied to
>         'struct cpuinfo_x86' after definition [-Wattributes]
>
> which -Werror turns into a build failure.
>
> The compiler is right to object to a type tag on the aggregate, and the
> issue is fundamental: every variant of an aggregate shares one DIE, so
> there is nowhere to put it. clang drops it silently and GCC warns.
>
> The tag is meant to record that a pointer points to per-cpu memory, and
> cpu_info is not a pointer.
>
> And this gets worse: for a pointer-typed per-cpu variable GCC attaches
> the tag to the pointee, so
>
>         static DEFINE_PER_CPU(struct bpf_hrtimer *, hrtimer_running);
>
> comes out as PTR -> TYPE_TAG 'percpu' -> struct bpf_hrtimer. The truth
> is the other way round: hrtimer_running lives in per-cpu memory and
> points at ordinary memory, while that record says it is an ordinary
> pointer to per-cpu memory. clang emits no tag there at all.
>
> Add __percpu_var, which skips the BTF tag (__percpu under sparse) and
> use it in __PCPU_ATTRS(). The cpu_info declaration above becomes
>
>         extern __seg_gs
>         __attribute__((section(".data..percpu" "..read_mostly")))
>         __typeof__(struct cpuinfo_x86) cpu_info;
>
> The pointer spelling, T __percpu *p, is unchanged and keeps its tag.
>
> A side effect is that an x86 defconfig built with clang (not GCC) loses
> 140 TYPE_TAG records and the 140 pointers to them, and .BTF shrinks by
> 3360 bytes. The reason is that before the patch, the tag on the
> declaration also tagged the type of the explicit cast in
> __verify_pcpu_ptr():
>
>         const void __percpu *__vpp_verify =3D (typeof((ptr) + 0))NULL;
>
> clang records the type of each explicit cast in DWARF, and pahole
> converted these types to additional "orphan" BTF records, not referenced
> by any other BTF record. The verifier uses the percpu tag only on attach
> function arguments and struct members. So the loss of these tags is
> actually a net improvement.
>
> Signed-off-by: Vineet Gupta <vineet.gupta@linux.dev>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Tested-by: Chris Down <chris@chrisdown.name>

[Severity: Low]
This fixes a GCC -Wattributes build failure and wrong BTF type tags on
per-CPU variable declarations introduced when __percpu gained
btf_type_tag("percpu").  Should this include:

  Fixes: 9216c9162378 ("compiler_types: Define __percpu as __attribute__((b=
tf_type_tag("percpu")))")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207192655.2479=
88-1-vineet.gupta@linux.dev?part=3D1
