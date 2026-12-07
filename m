Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671638;
	b=hIpLxokBRyCOySDn81jcAFzFxJfD7x7D1VZJ83NfjzsOsm+IZuYs3kNQWU24W9Sm3xmW
	 jciL8rUxE1oQm/nSM6G32mB+hN9dzcVh1qbUJZ/6UNuN2s33O7wSGSoEreWO4sYBWctIJ
	 nXaKrtIufSTbQy9Pzpx7EseZaUywUhclENwfgoigyp1We0po7P/w9aHFvXIKhhoegarme
	 +O8BC+l9q/+vuuUP/vbNM2Bnp19wh/HZCFHBMju4XiG5oM7h40TQ3MhjO+/seFoWof/oZ
	 Z0FI+5gTCqUw325TTI/f1iHtvSRXQvI204+ENHEnZDL7PvESRd5qN8zei3VFaJaBTtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671638;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=R24eQ0jwoMbVDFshuwLvuRYrkDCgObjftAHeCuk6OOk=;
	b=XuqZUQ/0Bsik8HJX388171dHiHjju8ZLA9Zneo4tuuZxR2tsTuQ0e3u1qlKqDLOr9mYH
	 JHgpjiGLYxpwfRFvXJCpPQlS7pVtc2hb53tB8pnTNAeHcOUtBO0JaqTBAVJv19+STU3Uy
	 zpspheKeA7o8f5rkOL90eHzWCFmJ3tJsBqUR4aKJXtFNPzAx55S6AVRHikTJp4epGT8gY
	 omL+UDqAaki916GA/GdDEhqGwS10WDJsREOP1xB7aD78V2BEX9i09fbDnlSWLXzhEuYHS
	 614u7nAcTp+9EZbfazlTx8RD4V8CZFq7Fid1CzZvQ4fnvx4jvw6iu/MscBess1RxaRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aoeWXeCf;
	arc=none smtp.remote-ip=95.215.58.141
Received: from mta1.migadu.com (out-141.mta1.migadu.com [95.215.58.141])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2076F606A32D
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 19:27:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2076F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aoeWXeCf
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=s68ogY7JOGjCqUyplaTSJWQFv8oQf8c//Fhis9l9/hw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796671635; v=1; x=1797276435;
 b=aoeWXeCfiBVVmK7xbqykhLFu7I381bslflpHnv9MfltmV425OT+fAXlXsQb0L5P9SL+972cG
 MivCrXIHRykoVyhOeziGQ1ckaXqki6hnRodrQ1v2kXYm8N+IINOhqZO7rSwY121Da79M2rKmkTe
 cs9Y58sui22MuEZvVnq6FhU4=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 6daa77f3bd80307b;
	Mon, 07 Dec 2026 19:27:15 +0000
X-Mizu-Trace-ID: 6daa77f3bd80307b
X-Migadu-Flow: FLOW_OUT
From: Vineet Gupta <vineet.gupta@linux.dev>
To: ast@kernel.org,
	andrii@kernel.org,
	daniel@iogearbox.net,
	bpf@vger.kernel.org
Cc: dennis@kernel.org,
	tj@kernel.org,
	cl@gentwo.org,
	linux-mm@kvack.org,
	akpm@linux-foundation.org,
	chris@chrisdown.name,
	acme@kernel.org,
	yonghong.song@linux.dev,
	eddyz87@gmail.com,
	martin.lau@linux.dev,
	nathan@kernel.org,
	nsc@kernel.org,
	linux-kbuild@vger.kernel.org,
	ndesaulniers@google.com,
	morbo@google.com,
	justinstitt@google.com,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Vineet Gupta <vineet.gupta@linux.dev>
Subject: [PATCH bpf-next v3] percpu: do not put btf_type_tag on per-cpu variable declarations
Date: Mon,  7 Dec 2026 11:26:55 -0800
Message-ID: <20261207192655.247988-1-vineet.gupta@linux.dev>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

__percpu carries BTF_TYPE_TAG(percpu), which records that a pointer
points to per-cpu memory. __PCPU_ATTRS() applies __percpu to the per-cpu
variable itself, so DECLARE_PER_CPU() and DEFINE_PER_CPU() put the tag in
declaration specifier position on the variable's own type.

arch/x86/include/asm/processor.h has

	DECLARE_PER_CPU_READ_MOSTLY(struct cpuinfo_x86, cpu_info);

which an x86 defconfig preprocesses to

	extern __seg_gs __attribute__((btf_type_tag("percpu")))
	__attribute__((section(".data..percpu" "..read_mostly")))
	__typeof__(struct cpuinfo_x86) cpu_info;

and GCC warns:

	processor.h:232:36: warning: ignoring attributes applied to
	'struct cpuinfo_x86' after definition [-Wattributes]

which -Werror turns into a build failure.

The compiler is right to object to a type tag on the aggregate, and the
issue is fundamental: every variant of an aggregate shares one DIE, so
there is nowhere to put it. clang drops it silently and GCC warns.

The tag is meant to record that a pointer points to per-cpu memory, and
cpu_info is not a pointer.

And this gets worse: for a pointer-typed per-cpu variable GCC attaches
the tag to the pointee, so

	static DEFINE_PER_CPU(struct bpf_hrtimer *, hrtimer_running);

comes out as PTR -> TYPE_TAG 'percpu' -> struct bpf_hrtimer. The truth
is the other way round: hrtimer_running lives in per-cpu memory and
points at ordinary memory, while that record says it is an ordinary
pointer to per-cpu memory. clang emits no tag there at all.

Add __percpu_var, which skips the BTF tag (__percpu under sparse) and
use it in __PCPU_ATTRS(). The cpu_info declaration above becomes

	extern __seg_gs
	__attribute__((section(".data..percpu" "..read_mostly")))
	__typeof__(struct cpuinfo_x86) cpu_info;

The pointer spelling, T __percpu *p, is unchanged and keeps its tag.

A side effect is that an x86 defconfig built with clang (not GCC) loses
140 TYPE_TAG records and the 140 pointers to them, and .BTF shrinks by
3360 bytes. The reason is that before the patch, the tag on the
declaration also tagged the type of the explicit cast in
__verify_pcpu_ptr():

	const void __percpu *__vpp_verify = (typeof((ptr) + 0))NULL;

clang records the type of each explicit cast in DWARF, and pahole
converted these types to additional "orphan" BTF records, not referenced
by any other BTF record. The verifier uses the percpu tag only on attach
function arguments and struct members. So the loss of these tags is
actually a net improvement.

Signed-off-by: Vineet Gupta <vineet.gupta@linux.dev>
Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
---
Changes in v3:
 - Rebased onto bpf-next. Context-only conflict with b07c1898b0e9
   ("compiler_types: Emit a BTF type tag for __iomem").
 - Cc kbuild.
 - Explained in the changelog where the BTF records lost in a clang
   build come from: the cast in __verify_pcpu_ptr() (Alexei Starovoitov).

Changes in v2:
 - Dropped the "message is confusing" sentence: GCC's "after definition"
   refers to the definition of struct cpuinfo_x86, not to the declaration
   of cpu_info, so the message is accurate (Chris Down).
 - Dropped 2/2, "local_lock: do not put btf_type_tag on the lock guard
   type". Only the tag on the typedef generates a warning, and that
   needs a GCC fix [1] anyway. The pointer usage "T __percpu *" is fine
   (Chris Down).
 - Rebased onto v7.4-rc2.

v2: https://lore.kernel.org/r/20261117220824.609017-1-vineet.gupta@linux.dev/
RFC: https://lore.kernel.org/r/20261110012235.1024461-1-vineet.gupta@linux.dev/

[1] https://inbox.sourceware.org/gcc-patches/20261112191815.884167-1-vineet.gupta@linux.dev/

 include/linux/compiler_types.h | 8 ++++++++
 include/linux/percpu-defs.h    | 2 +-
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/include/linux/compiler_types.h b/include/linux/compiler_types.h
index 8cfa555664e9..0d6bc569bf67 100644
--- a/include/linux/compiler_types.h
+++ b/include/linux/compiler_types.h
@@ -50,6 +50,7 @@
 # define __user		__attribute__((noderef, address_space(__user)))
 # define __iomem	__attribute__((noderef, address_space(__iomem)))
 # define __percpu	__attribute__((noderef, address_space(__percpu)))
+# define __percpu_var	__percpu
 # define __rcu		__attribute__((noderef, address_space(__rcu)))
 static inline void __chk_user_ptr(const volatile void __user *ptr) { }
 static inline void __chk_io_ptr(const volatile void __iomem *ptr) { }
@@ -68,7 +69,14 @@ static inline void __chk_io_ptr(const volatile void __iomem *ptr) { }
 #  define __user	BTF_TYPE_TAG(user)
 # endif
 # define __iomem	BTF_TYPE_TAG(iomem)
+/*
+ * btf_type_tag records "points to per-cpu memory", so it belongs on the
+ * pointer spelling only. Declaring the per-cpu variable itself puts the tag
+ * in declaration specifier position, where clang drops it and GCC attaches it
+ * to the wrong type, so __percpu_var leaves it out.
+ */
 # define __percpu	__percpu_qual BTF_TYPE_TAG(percpu)
+# define __percpu_var	__percpu_qual
 # define __rcu		BTF_TYPE_TAG(rcu)
 
 # define __chk_user_ptr(x)	(void)0
diff --git a/include/linux/percpu-defs.h b/include/linux/percpu-defs.h
index dbe3267a0a13..f53fc430aaad 100644
--- a/include/linux/percpu-defs.h
+++ b/include/linux/percpu-defs.h
@@ -45,7 +45,7 @@
  * that section.
  */
 #define __PCPU_ATTRS(sec)						\
-	__percpu __attribute__((section(PER_CPU_BASE_SECTION sec)))	\
+	__percpu_var __attribute__((section(PER_CPU_BASE_SECTION sec)))	\
 	PER_CPU_ATTRIBUTES
 
 #define __PCPU_DUMMY_ATTRS						\

base-commit: a1cee05b9e57ac871fbc20ff7dfc093b22b9923f
-- 
2.53.1-Meta

