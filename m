Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798895180;
	b=Bi6RYyA4kskjpXtngbyL0riPMsdeo2s2IbP3QQzLUmbmC8eWa3Fcj6AJq79sYr8Z7R/Q
	 NS5esmDLdRbM6dNeIRMRZhEvQsG1ncC3NJgtjv1+p8aBUrugDNAWG17m8rhffHNKnB72O
	 303ZGA0sjwwd3mcw39BDLyxsErQeJiaqVBR027vk2/MeXbzlDi8IHkAhBEdtOiQFMhpaV
	 a3VngOIkBJL0bB9uSzL7AYXf/Ns6X7vG3rfEiuwgj/lb71/8NBUblrUNmI+l+tlzMxXx9
	 lFYi7m7xIyXAs5rv4/wOZd3dHWcur1gXmS+aoa9U9/G766QcNZfgJkgs2iDrHZiz76A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798895180;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=hxdd+DllkOR41ZPbZH+vnDicbYcBhBdpzKFHVi22mzU=;
	b=pwgnuSZt7m+eH+s8rzx9lNLgHcTiulxkDWqf0T1+yGg83FhfzvIa4KzUGT25I1qtMTPW
	 Rl//5j4zmBkMHouEDQ7WESWwRua4pcK4Uy1um6Q48OlRTvr0cXej8Plb9NM9RaAhn8ez3
	 yOXRepmgIlfgoArwWEIbzTZ3EIKt6gCIoZ9aUh5X8OXGi0qQL1v0KAop+MciFKoducrQd
	 Xsg5bZ/e4FZaqifzGumn9dV97PgbF7hoGH0vxi5Uj5yswoKsj2xzzrabBp6k7olE0SUf7
	 jhFpQxhgXv6G4qBBkcu/VSEVEUIA3M8mBlsuGGu0GAtN3GsFKHkKjwfa53n6V/8WB/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="aEuA/8xE";
	arc=none smtp.remote-ip=91.218.175.81
Received: from out-81.mta0.migadu.com (out-81.mta0.migadu.com [91.218.175.81])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ECD7606A31F
	for <bpf@vger.kernel.org>; Sat,  2 Jan 2027 13:06:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3ECD7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aEuA/8xE
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=3sNECm58cwkWMDS+D4KjIENSg1fzSIOU8d1LSs5XIFg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798895176; v=1; x=1799499976;
 b=aEuA/8xE9GilMVVlGL8HAqdZ/GBOEGkxK37h6gLrawMzNu8lqCFKOL2+0YV1c6DsLMpV0Iwv
 qCYa6SuSiIWdvyw6JVgMbcM/q6kIBGlTE81ft8yHwsQEhSOm1p1I397yTZiNgL4Z/oPNaq0ukwF
 yG7glIRhqC2lCpPhJUilmJ8U=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4bf782713dcaa3d0;
	Sat, 02 Jan 2027 13:06:16 +0000
X-Mizu-Trace-ID: 4bf782713dcaa3d0
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: chenhuacai@kernel.org,
	yangtiezhu@loongson.cn
Cc: hengqi.chen@gmail.com,
	vincent.mc.li@gmail.com,
	guodongtai@kylinos.cn,
	bpf@vger.kernel.org,
	loongarch@lists.linux.dev
Subject: [RFC PATCH bpf-next 0/7] resolve_btfids: Add LoongArch support for CONFIG_BPF_FMODRET_SCAN
Date: Sat,  2 Jan 2027 05:05:53 -0800
Message-ID: <20270102130601.362621-1-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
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

From: George Guo <guodongtai@kylinos.cn>

I am working on LoongArch support for CONFIG_BPF_FMODRET_SCAN. I want
to get feedback on the generic changes before going further.

This series lets CONFIG_BPF_FMODRET_SCAN be enabled on 64-bit
LoongArch, so that fmod_ret programs can attach to the functions that
resolve_btfids tags there, as on x86-64 and arm64. Vincent Li asked
for this on the LoongArch list [1].

LoongArch code needs a few things from the generic part of the scan
that x86 and arm64 do not:

  - A return is "jr $ra", which is a JIRL like indirect calls and
    jumps. Patch 1 lets the return pattern carry predicates, so that
    the decoder matches only JIRL zero, ra.
  - IS_ERR() compares with a register that holds -MAX_ERRNO:

	lu12i.w t0, -1
	sltu    t0, t0, a0
	masknez a0, a0, t0

    Patch 2 folds a constant in a register into the compare, for
    sltu and for the branches bltu and bgeu.
  - "c ? -EFAULT : -ENOSPC" becomes maskeqz, masknez and an OR.
    Patch 3 follows such an OR as a select. Without it,
    bpf_testmod_retval_called() has no tag and the fmodret_retval
    selftest checks nothing.
  - R0 is the zero register and has to be register 0 to keep the
    numbers of the ABI. Patch 4 lets a zero register be in the
    register list, and keeps the condition of "blt a0, zero" (bltz)
    from being inverted.
  - LLVM does not say isTrap() of the break instruction. Patch 5 lets
    a pattern mark "break 1", the BUG() and WARN() of LoongArch, as a
    trap.

Patch 6 adds the LoongArch decoder, and patch 7 allows the option.
Nothing changes for x86 and arm64: their self tests pass with LLVM 21
and 22, as do those of LoongArch.

With GCC 15.2 and LLVM 21 on the build host, the scan of a LoongArch
kernel (about 2300 modules) reports:

  FMODRET 9092 of 78423 functions are tagged, 0 of the 39614 which were scanned cannot be decoded

and the modules have 20786 tags. The tags of bpf_testmod.ko match the
table of the fmodret_retval selftest for 54 of its 55 functions,
including the WARN(), store and spill cases. See the open points for
the one which does not.

The trampoline of LoongArch sign-extends the low 32 bits of the return
value of a program for an int function, as check_fmodret_retval()
expects. For bool, char and short it does not narrow the value yet,
which "LoongArch: BPF: Fit the return value of a prog to the return
type" fixes. A v2 of that fix will be sent to the LoongArch tree
separately [2]. modify_return_width will be enabled for LoongArch once
that fix is in mainline.

This is an RFC because patches 1 to 5 change the generic decoder, and
I would like feedback on whether this is the right way for a third arch
to fit in. Open points:

  - The conditions cover beqz, bnez, bltz and bgez. Other compares of
    two registers are left without a condition.
  - "x ? -1 : 0", which is sltu and sub.d, and selects of two
    constants other than the masked ones above, are not followed. That
    only loses errors.
  - bpf_testmod_retval_compared() keeps -ENOENT in its tag. GCC
    compiles "err == -ENOENT ? 0 : err" in its caller to

	li.w    t0, -2
	xor     t0, a0, t0
	maskeqz a0, a0, t0

    which has no compare, so the rule for the errnos a caller tests
    for does not see it. This only leaves an error in a tag. Should
    such an xor count as a compare with a constant?
  - Not yet run in a VM: fmodret_retval and fmodret_untagged are
    still to be tested at run time.

[1] https://lore.kernel.org/loongarch/c5f9ff8-ecec-e033-a1d8-4fb53392c41f@gmail.com/
[2] v1: https://lore.kernel.org/loongarch/20261213084828.176663-1-dongtai.guo@linux.dev/

George Guo (7):
  resolve_btfids: Allow predicates on return instructions
  resolve_btfids: Recognize comparisons with constants in registers
  resolve_btfids: Fold complementary masked selects
  resolve_btfids: Allow a zero register in the register list
  resolve_btfids: Let a pattern mark a trap
  resolve_btfids: Add LoongArch64 instruction decoder
  bpf: Allow CONFIG_BPF_FMODRET_SCAN on LoongArch

 kernel/bpf/Kconfig                           |   2 +-
 kernel/bpf/verifier.c                        |   4 +-
 tools/bpf/resolve_btfids/llvm-mc.sh          |   1 +
 tools/bpf/resolve_btfids/text_flow.c         | 101 ++++++++++-
 tools/bpf/resolve_btfids/text_flow.h         |   4 +-
 tools/bpf/resolve_btfids/text_insn.h         |  14 +-
 tools/bpf/resolve_btfids/text_mc.cpp         |  57 ++++--
 tools/bpf/resolve_btfids/text_mc.h           |  19 +-
 tools/bpf/resolve_btfids/text_mc_loongarch.c | 181 +++++++++++++++++++
 9 files changed, 356 insertions(+), 27 deletions(-)
 create mode 100644 tools/bpf/resolve_btfids/text_mc_loongarch.c


base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.53.0

