Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=93.119.12.212
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421236;
	b=2TXb+IBFaWM1exem6KcMgGNtxgCnk6BRBBlJGWSsKatmRWxiU4S4cnCOWY6urnm7SziD
	 bkMhYMVqIdEFu2hi5atFIt6S350hrp4uW7R7aDyYzpFDlA5i5FXWvKSOaih85PeOPaFO1
	 YER+9oKWVNfUWPseE2dwkMjPnZT1LzMq6QConw3u3NZzr8n3WZCH8wIjEXcfBd3cNDjz0
	 gNNuq898sIHLo8oAOFm7jRNN1sIorGv+YWNSdmAj6lMU9q4ndF39Zd3xFLp/bplTdN61j
	 Lk9Anb9NmyB2RbgHNLB/6I9T0BMbSny5ld9B/TmDlfLavL/X0Sv8+KznsSz0WWpDTmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421236;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=e2L63tDuZdD5oWQbgZfbXPo7d6vKxvPwYcp89ozIdao=;
	b=Y2UhgteE+0r9EuU1aMzVxHZPHVfRFHTbfHz6QA7I2LIKj55J2L2MBOGBOb99s2bkew2Y
	 jRkETsV/hK6CgZa6aoJXiHMyQOocZ+DFtsfp9emXsEBAnbeBWk0vssaIXTNDvWh+9+dR8
	 E26swjWvKaQhVqt8Hupn8Umwf8/syDaa7C0Hq+vGimCUCeLzaEpmULog+/7TAv70pzIuX
	 KsvXlDfruIKLsnmjjhMehDgtZL8FCgEEiAookmiyfrwXoVuvTZ4ee7us6aSPby2iBsERl
	 DFkShQ+kO9cHKxWjYvNi/Hc94bXdvZqayGAoodQbwTWQkEzC0zgBecsI1ikX6xoef2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=maze.io;
	spf=pass smtp.mailfrom=maze.io;
	dkim=pass header.d=maze.io header.i=@maze.io header.a=rsa-sha256 header.s=dkim header.b=BBTcwCmo;
	arc=none smtp.remote-ip=93.119.12.212
Received: from ender.maze.io (ender.maze.io [93.119.12.212])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB991606A31D;
	Wed, 16 Dec 2026 11:40:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB991606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=maze.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=maze.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=maze.io header.i=@maze.io header.a=rsa-sha256 header.s=dkim header.b=BBTcwCmo
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 647E12B8EB7;
	Wed, 16 Dec 2026 12:40:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maze.io; s=dkim;
	t=1797421231; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=e2L63tDuZdD5oWQbgZfbXPo7d6vKxvPwYcp89ozIdao=;
	b=BBTcwCmoh4TpgIsUaq8p5jHSwZmujFaOcvIecvzWu0z2424lZIJpMtoJ9FYBfjL2+raE69
	ZzlCxtqytwGCAFTYQ3fTspnxP0/ucF6IcR+UyEM2xr6O7KL6vnH/kacM78l+mdOSNR94NK
	4sbZveKy+vhenT0rjPxqAxQuaD0yG2h2xHn/20FuBNuXZI6sMIIFYtouWfzOXNsRg4bD1c
	r8Zlwmb0WJUZlqsHk8+2Qk6X/7qTEJihQV8utppMoToPmy0IQZzNZ+ZICAQzSkKlkedFeb
	eX3D5a1zHds/VzFzN9GR+Zt3HUzh3OkXMMwik13fQy6kgFLx/gR5Xu5z0xa72A==
Message-ID: <3cb42c1d-b03d-4ee9-a7ad-d57fa97e8fc3@maze.io>
Date: Wed, 16 Dec 2026 12:40:30 +0100
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (macOS/Silicon)
Subject: Re: 6.1.y: ld_abs subprog exit backtracking fix (CVE-2026-98085)
 missing
To: Greg KH <greg@kroah.com>
Cc: stable@vger.kernel.org, bpf@vger.kernel.org,
 Eduard Zingerman <eddyz87@gmail.com>, Daniel Borkmann <daniel@iogearbox.net>
References: <c38806ca-f061-4315-955c-b42e101105e5@maze.io>
 <2026121549-eclair-swear-0013@gregkh>
Content-Language: en-US
From: Wijnand Modderman-Lenstra <maze@maze.io>
In-Reply-To: <2026121549-eclair-swear-0013@gregkh>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3


On 15/12/2026 18:06, Greg KH wrote:
> On Tue, Dec 15, 2026 at 05:49:39PM +0100, Wijnand Modderman-Lenstra wrote:
>> Hi,
>>
>> 6.1.y has carried commit ee861486e377 ("bpf: Fix ld_{abs,ind} failure
>> path analysis in subprogs") since 6.1.183, as de1055e7f9e6. It does
>> not have the follow-up 387b1baefbb7 ("bpf: backtrack_insn(): Handle
>> ld_{abs,ind} subprog exit edge", CVE-2026-98085), which went to 6.6.160,
>> 6.12.114, 6.18.57 and 7.2.7. I assume it was left out because it does
>> not apply: 6.1 has no backtrack.c, no bt_subprog_enter() and no
>> per-frame backtracking masks.
> That is correct, so what exactly is the problem?  Please send a fix for
> what you feel is needed.

The 6.1.183 backport de1055e7f9e6 taught check_ld_abs() to model the 
ld_abs/ld_ind subprog exit as an implicit return, but backtrack_insn() 
was never taught to stop there, so when a register other than r0 is 
tracked, the walk crosses that edge still in the caller frame and reads 
the callee’s insns as the caller’s, so the caller’s register is never 
marked precise and differing states can be pruned (the unsound-pruning 
half of CVE-2026-98085; 6.1 can’t hit the oops, having no frame index to 
underflow).

Upstream’s 387b1baefbb7 switches frames, which 6.1’s backtracker can’t 
do, so the patch below falls back to mark_all_scalars_precise() for any 
ld_abs/ld_ind that can reach the implicit exit. Built and tested on 
6.1.195 (x86-64).

Cheers,

~maze

|
bpf: backtrack_insn(): fall back for ld_{abs,ind} subprog exit edge [6.1 
only]
Since the 6.1.183 backport de1055e7f9e6, check_ld_abs() models the hidden
"r0 = 0; exit" of an ld_abs/ld_ind in a subprogram as an implicit return
to the caller, but backtrack_insn() never learned about that edge. For
ld_abs/ld_ind it returns -ENOTSUPP only when r0 is in the mask; otherwise
it returns 0 and keeps walking, so it crosses the implicit exit still in
the caller frame and reads the callee's instructions as the caller's. A
callee write to the tracked register is taken as the caller's definition,
backtracking stops early, and the caller's register is never marked
precise, so states that differ in it can be pruned. That is the
unsound-pruning half of CVE-2026-98085. 6.1 cannot hit the
__mark_chain_precision oops that upstream 387b1baefbb7 fixes, because it
has no frame index to underflow.
6.1 has no bt_subprog_enter() to switch to, so fall back to the existing
mark_all_scalars_precise() path whenever backtracking crosses an
ld_abs/ld_ind that can reach the implicit exit, i.e. one in a subprogram.
subprog_info[1].start is the first instruction past the main program (and
the end sentinel when there are no subprograms), so the guard stays false
for the main program and for straight-line programs.
Reaching precision tracking needs CAP_BPF.
Tested on 6.1.195 (x86-64). With the v7.3
verifier_subprog_precision selftest ld_abs_backtrack_both_paths (callee
"r7 = r1" changed to "r7 = 0" so the mask empties on the callee
instruction), backtracking the implicit-exit path used to walk into the
callee and clear the caller's r7; it now stops at the ld_abs and falls
back, and the program still loads. On the v7.3 verifier selftest corpus,
the 1515 cases that completed on both patched 6.1.195 and stock 6.1.194
gave identical results: same verdict, load outcome and errno in every
case.
Fixes: de1055e7f9e6 ("bpf: Fix ld_{abs,ind} failure path analysis in 
subprogs")
Signed-off-by: Wijnand Modderman-Lenstra <maze@maze.io>
---
kernel/bpf/verifier.c | 9 +++++++++
1 file changed, 9 insertions(+)
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -2720,6 +2720,15 @@
*/
}
} else if (class == BPF_LD) {
+ /* An ld_abs/ld_ind in a subprogram has an implicit subprog-exit
+ * edge (see check_ld_abs()) that this frame-less backtracker
+ * cannot follow into the caller, so fall back to marking all
+ * scalars precise. subprog_info[1].start is the first insn
+ * after the main program, so the main program is unchanged.
+ */
+ if ((mode == BPF_ABS || mode == BPF_IND) &&
+ idx >= env->subprog_info[1].start)
+ return -ENOTSUPP;
if (!(*reg_mask & dreg))
return 0;
*reg_mask &= ~dreg;|

