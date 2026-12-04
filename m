Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413343;
	b=ojOms6RzQcuzZmujTUpWLBOcf0c2j7VeAtQTdW9WAZ3Lc14QAZN1rbuWgD1qYaAyZMz0
	 g4pbZn6dJbCHVFqsoqprd1W/fM0LhnsLIky2HDz3wW4BQMrC1l6/gt9G2aFxj7GKFZkAO
	 mHPMmv2+TFYTaD3EhNALm3+GjYfBIUqPwzRbT0znKipZMHeLgI0/c8cdvWA0omL3ODieA
	 E9QwHJ9HGLz86IhBVnvu4TcbI1vinzRoSL6S7Evss6CoWFxa3P0qZgLYUOQREyQQH6Z+m
	 QCX0c4mVBln7Rm6+JdGLrPTN8p638rdlVeA6vWKTvPvPXVp7SVHKFg0Ub+zAomGRJNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=dgWjwE3UVevL5gei3kEGVRv9J2rXVSB4Jy/+J2m+iVI=;
	b=jUbnOGY+EYTPSaC4kP+P88pIFyHgoHDXqgd2KnKSKPuSRB8wr1t1vMkcdKcGFGOTcFMa
	 5Pk1OSxfFGN8cO7r1z4XA/hOt5J+h4yjt2OvuTZ8G24ytBvanF42zV6YMuEPGE+KZpKJg
	 gVtB8f3hzPi2HiJWb8giIW4nqBvz7Gjl4VrkjhKXHbuc5n/JiLScPyV03uUxq1MEXopQC
	 VXRXbiTUIZkNQvVnHmvkPPRbn1Gwhd6jFpVPt3QgEPUg2echGQx4+DXwbi7igLWBlKoSd
	 PaSQxErFiURUvq7SOBMyyItV4LSwhFJ5bWZo6Ivk8dUS1YICuBbQaxO0R7cd8qNHr4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MQXUZXvS;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80977606A322
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 19:42:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80977606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MQXUZXvS
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8df56ef2a1aso122819b3a.2
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 11:42:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796413343; x=1797018143; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dgWjwE3UVevL5gei3kEGVRv9J2rXVSB4Jy/+J2m+iVI=;
        b=MQXUZXvShLv2EdioDjsn688LeWqfvAQawMqijK5o0VASgK5yZ/wrA5kmLtqapHRocX
         n/zZzv1R9jbjB6vYOJEqVt0z014nDyuWA8f0BwdEipcAWoRm4uEu6zkzqRFJ6i/jAlox
         8D1by8G3WJOUQfxQGXP0PUqxRflfWr/tQ01M8/F7dcREjRlmkhwAij28v0CbAEPtdUiG
         oZFEdeyudFJMAwwUl0iWYIf4HA5RauHAYrxuTA14iIcHzm0A8XhuDR2vUy9eFzO1Zdij
         iZcHaZ3uptR4ccl9MpafP0BsusU5crtzLfeJ9wLZCYChwpLF8WwpWLlIbuWQAkOvzsGS
         V6vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796413343; x=1797018143;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dgWjwE3UVevL5gei3kEGVRv9J2rXVSB4Jy/+J2m+iVI=;
        b=CkCfQ09RSs36qfZoDiv8i3LX043wQ/TMx3JtnKm+I5hTILxwe0qSRz3jKm2kV3PBEZ
         CkeZNwRoTTnm86FriT9FJUoQndP3A5vTsYz+krpWWoRnW79POniZPHVcQiufrseodt5t
         Vwy/gqa5Aqzgkuxzr3Wg1mCAmKw/IwDTKSrjalKrbz+ViQk1/uSwxy1Mk74IudoxEVRj
         ll1w6t16ZMnpvabG2euAU/N6DhFY1sNEZ4DMh2TIE8VMj27fOS99M1N1W88VjqgSyxtJ
         jJtMLnDuXTk54+QOr4g4PaCEovVvUn1iJ99A3imEC16LY+4IA03wdp6+LTzzm7BoTf89
         mnEg==
X-Forwarded-Encrypted: i=1; AL+hErE7b53clEE/5sMsD+zWaijW7CW0HwHC3eb8Vh6UWAtsE8dsvmnMDbMQFG4xUakJJ48CUkU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBtLbkgJrRfWFjLxANB2Lln22Qnmj77OHSLkCQJA5M350Hcllu
	Ek4//nHkrWVghmta/sQD02pqD9QXElwTKu5FbL9MR8LhdE4G4itjWIoi
X-Gm-Gg: AZFdTZerYe5xLEtD5TkiOwTfxFwEe38MrCu79CKKvF5xdMkHcQ2TcBldzRt3kXYTUp8
	wmSeRAKwY2zl6zMnmNEmV3lIqqSVQKhe5bYPAsfOrKTXfNc4WzVHu+rUGR6HAp13VEM8juJFVr3
	xUDhN9KNrDdi4yoMOyjAZ//nzuJF998HdTsSDVJdvDBkIOgUUHMYGjTXkI95NjHzfABMKUkAsnF
	xpWS13kNBUNgMmN7sYjsMVzOj8XRcQ9p+hEHGAMWKruIEbMtE1CvQwJw/3nA0/gphWMVhzy2kCw
	qSIypKXFJOSrvtkTiDSKH0tA6eyieKDmsIEVUpgiKjboWc0pwMpM5oC0yudq3/sNCTf9izzwy8v
	nhR2WbtSHrIzzxDSBarvX+dlizJP482sk9r4lgRb33YbZZAkVrULtMcN8wFam6ID76JPMraFAlt
	ll97uDrLO3sYhEWsMxG/mMffvnxvy/tPxSniVt/+m7ZWTXK6OZSYUQLmNzPBpH/IaDJDGirZ6uW
	sna60CxjH40iq+qNZ/ZMOIFPNqG0sqBOpyrDwSxg05xiSfITC9fTl8kOnTNifN3mFs8WhtHRAbL
	Iwclvk3ypYo+5LFqACMiHUpKBd2I9ft7tzQCIrvdHN5TGvG09Q4Cz8DFglHPWt94Mg6PVvT1dcL
	zxXiExjFwQEXfFzrUvu3L07RK1jA9f8KEWA==
X-Received: by 2002:a17:90b:4c46:b0:3b0:accf:5c66 with SMTP id 98e67ed59e1d1-3b5e0696092mr2514469a91.49.1796413342683;
        Fri, 04 Dec 2026 11:42:22 -0800 (PST)
Received: from localhost ([153.61.198.255])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10dadsm10863064a91.5.2026.12.04.11.42.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 11:42:22 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 19:42:21 +0000
Message-Id: <DNC7DS9HOMRB.2BZDDXJNMKFT2@gmail.com>
To: "Valentin Schneider" <vschneid@redhat.com>, "Dave Hansen"
 <dave.hansen@intel.com>, "Viktor Malik" <vmalik@redhat.com>,
 <bpf@vger.kernel.org>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "John Fastabend" <john.fastabend@gmail.com>,
 "Thomas Gleixner" <tglx@kernel.org>, "Borislav Petkov" <bp@alien8.de>,
 "Peter Zijlstra" <peterz@infradead.org>, "Josh Poimboeuf"
 <jpoimboe@kernel.org>, "Pawan Gupta" <pawan.kumar.gupta@linux.intel.com>,
 "Ingo Molnar" <mingo@redhat.com>, "Dave Hansen"
 <dave.hansen@linux.intel.com>, <x86@kernel.org>, "H. Peter Anvin"
 <hpa@zytor.com>, "Tomas Glozar" <tglozar@redhat.com>, "Greg KH"
 <gregkh@kernel.org>
Subject: Re: [PATCH bpf-next 0/2] bpf, x86: Restrict BPF JIT IBPB flush to
 CPUs that ran BPF
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
In-Reply-To: <xhsmhpkvhlz1b.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
References: <cover.1796391323.git.vmalik@redhat.com> <xhsmhse0dm6n9.mognet@vschneid-thinkpadt14sgen2i.remote.csb> <1f691f58-62bb-4d6a-bff9-dfd721517265@intel.com> <xhsmhpkvhlz1b.mognet@vschneid-thinkpadt14sgen2i.remote.csb>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, Dec 04, 2026 at 09:46 AM Valentin Schneider <vschneid@redhat.com> wrote:
> On 04/12/26 08:37, Dave Hansen wrote:
>> The NOHZ_FULL people aren't running untrusted code anyway. So I'm not
>> sure why they care in the first place other than being confused.
>>
>> Shouldn't you be getting them all running mitigations=off in the first
>> place?
>
> That would make our lives so much easier :-) Unfortunately, no... AIUI with
> Openshift we can have all sorts of things running on the HK CPUs, it's all
> containerized but that doesn't really count anymore.

if untrusted tasks stay on HK CPUs there is no need to track every prog.
Lets flush HK CPUs as today and track nohz_full CPUs only.

So JIT marks the CPU in the epilogue of unprivileged cBPF only.

I'm strongly against penalizing eBPF.

Instead of patches 1 and 2:

diff --git a/arch/x86/include/asm/nospec-branch.h b/arch/x86/include/asm/nospec-branch.h
index 1abeb9a..8ad4a94 100644
--- a/arch/x86/include/asm/nospec-branch.h
+++ b/arch/x86/include/asm/nospec-branch.h
@@ -444,6 +444,7 @@ extern void write_ibpb(void);
 
 #ifdef CONFIG_BPF_JIT
 extern void bpf_arch_ibpb(void);
+DECLARE_PER_CPU(bool, x86_cbpf_ran);
 #endif
 
 #ifdef CONFIG_X86_64
diff --git a/arch/x86/kernel/cpu/bugs.c b/arch/x86/kernel/cpu/bugs.c
index 4ced10c..baefb8f 100644
--- a/arch/x86/kernel/cpu/bugs.c
+++ b/arch/x86/kernel/cpu/bugs.c
@@ -13,6 +13,7 @@
 #include <linux/module.h>
 #include <linux/nospec.h>
 #include <linux/prctl.h>
+#include <linux/sched/isolation.h>
 #include <linux/sched/smt.h>
 #include <linux/pgtable.h>
 #include <linux/bpf.h>
@@ -2251,14 +2252,24 @@ static void __init spectre_v2_update_mitigation(void)
 }
 
 #ifdef CONFIG_BPF_JIT
+/* Set by JITed unprivileged cBPF on exit, with nohz_full= only */
+DEFINE_PER_CPU(bool, x86_cbpf_ran);
+
 static void __bpf_arch_ibpb(void *unused)
 {
+	this_cpu_write(x86_cbpf_ran, false);
 	write_ibpb();
 }
 
+static bool bpf_cpu_needs_ibpb(int cpu, void *unused)
+{
+	return housekeeping_cpu(cpu, HK_TYPE_KERNEL_NOISE) ||
+	       READ_ONCE(per_cpu(x86_cbpf_ran, cpu));
+}
+
 void bpf_arch_ibpb(void)
 {
-	on_each_cpu(__bpf_arch_ibpb, NULL, 1);
+	on_each_cpu_cond(bpf_cpu_needs_ibpb, __bpf_arch_ibpb, NULL, 1);
 }
 
 static bool __init cpu_wants_ibpb_bpf(void)
diff --git a/arch/x86/net/bpf_jit_comp.c b/arch/x86/net/bpf_jit_comp.c
index c3edda0..4edf578 100644
--- a/arch/x86/net/bpf_jit_comp.c
+++ b/arch/x86/net/bpf_jit_comp.c
@@ -13,6 +13,7 @@
 #include <linux/bpf_unwind.h>
 #include <linux/bpf_verifier.h>
 #include <linux/memory.h>
+#include <linux/sched/isolation.h>
 #include <linux/sort.h>
 #include <linux/extable.h>
 #include <asm/extable.h>
@@ -3913,6 +3914,13 @@ emit_jmp:
 			    !ns_capable_noaudit(&init_user_ns, CAP_SYS_ADMIN)) {
 				if (emit_spectre_bhb_barrier(&prog, ip, bpf_prog))
 					return -EINVAL;
+				if (static_branch_unlikely(&bpf_pred_flush_enabled) &&
+				    housekeeping_enabled(HK_TYPE_KERNEL_NOISE)) {
+					/* mov byte ptr gs:[x86_cbpf_ran], 1 */
+					EMIT4_off32(0x65, 0xC6, 0x04, 0x25,
+						    (u32)(unsigned long)&x86_cbpf_ran);
+					EMIT1(1);
+				}
 			}
 			/* Deallocate outgoing args 7+ area and the slot of BPF_REG_ARENA_SP. */
 			emit_add_rsp(&prog, outgoing_rsp + (arena_sp_save ? 8 : 0));

pw-bot: cr
