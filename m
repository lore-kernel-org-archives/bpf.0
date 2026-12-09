Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796835923;
	b=xhiv7VhV5genBxVm1YOC22WVY1UQSRPoi4MfSqWobQ+K4WAgE3LwNBywfrxLcnqYNa6r
	 Z5eeX2lK9fHBMIcYt/wlY0rkKhPs7U32mGCXeZrSWUhw6FbyVxgB/gRK2cMhLkhz/GOuJ
	 pNZ7W/Yj9ToJxvT3/8dLofeNtcAG/bGE1ZNXAvroaPuKcC52ZssOQQtw71KmyqK1IdtLC
	 ajYS1zIe9/FDYP6guSRU769K81Nx5+V1Yyte0StTckHNOBeQCjWIskThPnG1tIXtgc20O
	 vfqdQEfvjDuzg7L4cnenlDzjGSLjqh3Daq50tJ63AlaH1JW/DlgIfOScLJEAAxpaltw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=XIhZmYYwcmF1B8+6uGmINCttsaP8XYTh5v+tYiVJ2v4=;
	b=mzCaWeBvYl9iE+fCUt3thilq3LelsQHgS5MZZ/4l/Eb3NiRyNOeDg5S6OvajgPkvm5/u
	 yLdZpyOXGpAq+2phy7VdW3wwzpneaBmnNsV09bQVWwA5kBaTVXNNTLRVsaOT9UTWDqXUz
	 W9Dp8RFniOf1dJl385lVPob71/6rwm2ndxWjiE2Br1Kmj9AuzG0eyvaTI+eeXJPJfjwXf
	 IDGFVzjMhO0T/STEOB55budH4hAZbeTCoY61S/oKqVh3FQlMFjrC7q2XB6QK08WrpEdhD
	 N50xbKA3FrLdREorRmWS3wwZfA/hjjpcrkGxjlp755Iky7h8OwosY+bX5g79vvAH8nw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=galois.com;
	spf=pass smtp.mailfrom=galois.com;
	dkim=pass header.d=galois.com header.i=@galois.com header.a=rsa-sha256 header.s=google header.b=mP+dP1Cp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27BFA606A31D
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 17:05:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27BFA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=galois.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=galois.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=galois.com header.i=@galois.com header.a=rsa-sha256 header.s=google header.b=mP+dP1Cp
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38747f42472so1775886eec.0
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 09:05:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796835922; cv=none;
        d=google.com; s=arc-20260327;
        b=khLW4xvEKNYbyMEXKVWJgrml2cocf69SylMVeymqRD9pgtCIrfVittzQg7WLZXSsI8
         nEBBeVQcV6v/E0oEe0TDugD3t+HClrngRNbgLZ1Rf3zIsmYYEYXt9wjyvKJm9NbKykAm
         Lr+JcdaU1fQpA3Jr2ok0hBWiwYOjpU1zwX3BW6/wQkovchUOJfIMkqvg7is5b4x9GLaB
         jPecKk+G7nPH005RVHplkypeBV0X6dWJHMPHqWx3DRddR5FbczQdMZSeccAubbmLqHRf
         REfnCapdGptU6lRHj207itgu0dU2gd02NBbgqZ9Uei2Mt0M1ovgS3owkpZolYUmQICzy
         0JUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=XIhZmYYwcmF1B8+6uGmINCttsaP8XYTh5v+tYiVJ2v4=;
        fh=nA4GeJLaAa/c5TDyeAsJdKyQTipIqGftkpGkjru1Klo=;
        b=UY/flBc4V0FWKDCl3zW1597yV4jasLxSrdHY428HtFuKgNcAJ5bxfop5ctgJ9rwrwj
         cvNTEIuwQOwOX9lipTzGIP06d3d820Hd3fpZICbuIqMiZVsXqz0z0fTu7gyADdCqjqqu
         WS/MaqfYRvq3FXaxdniUpDQraglz2Yxp78MYIRFE+F4Gq9yLwf0Abu4oqZ51ieiZSezD
         Sdd7ZJexMqQh1jKYyr+n6M6ZRYh2MYPD1YLMVRdlBB/82VkW0sIsUT3/BN9S+sQyga8H
         initYp8lccURcda1KtARh2da3VLXAi8vLe1PGQlgXMH/npbWTDfWiX4VOHpIM0b37s7g
         qd2Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=galois.com; s=google; t=1796835922; x=1797440722; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XIhZmYYwcmF1B8+6uGmINCttsaP8XYTh5v+tYiVJ2v4=;
        b=mP+dP1Cp+7ElFjZ8LDzE3/+V/5nk7w0eW71qqzGbCS4LpRMSQCj3qfCW8MIwkNddgE
         lU04riDG9d6Tu3ZWs0zG/Ka7dMCT1ubHd6bBKV6k3MULD/Q71oYIUodXwc06uGn13MBq
         pZXUS1t2m3rUt++LUxtByXWks6SPnKxW+sBBPSICndPStQYOuIGJWxsSa5C3KCefXeFz
         zK+EO8exCOHKnrUGXX+VwZd/ecmf578Pez6iLaPzcYTyR7QSTK5DZWdKzu/wY5rg6xGn
         cfz8xQ22lCuTDdkmmXdh0H4c/ZN6of+HWQYUu16sJsUyx6K7Gf1d2vVajASdX23LY8WN
         KRHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835922; x=1797440722;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XIhZmYYwcmF1B8+6uGmINCttsaP8XYTh5v+tYiVJ2v4=;
        b=t68t9hI/zDFa9KynaD25/TqiKLv76+RYPYwPDrqZpF9TTIdBReWB5XYVd2PqSj6ybk
         31DNpykCojOvVKDp8REDgdEe/RlKVB+1yyQ/SD/ZchIfK4BpBgvJjFc9+yUijmWurZ1J
         C8JONb5YgKamv1YF3vcZgb2unfumP4tzBlLR60/gQj1dDcQG2pGdeoXhzPRTQJ/mqv07
         2AWvdcRTghdvX8XyBPRqrCFB3UAUD4WHzeFlMCjCscpCbCf7+11CJ9WkuUTuv53B9737
         XBSf+DLXfy6NWcFXV0xJ1BVaOm6cmvDF/YYItJQpBZVJtEHEJzrQ5iEjNpLQ/akAiTCB
         wsdw==
X-Gm-Message-State: AB4q+uFQB+5N6asNQv8g3UYLK+9YtQJfFlL6zE4WV8Oz6EXhNjbTF555
	oqq/d7aIvjFtsUV/CyFKrn/iNh5a3kJqMzOb130EtfNtMxtwWjtVpU6f0avYTTvOSj578InwLJc
	7hA4EkGWC9TIYPxDjuNpZT8UjBl/3rZ+ZSkKyjhLRCLPMVer7kidE+7DTNQ==
X-Gm-Gg: AZFdTZf+DG0Oz/beO+nIXilsuolUP2CIAL7M/6pgpYalt1uLVw3pfPoGyvRN5arvVLD
	6lEPoaPpzllF7zn+vwjCZgesngA7fuR2RH8VHBfhgFu/jLUOd4QQtkg7/J+vFUL7ebVibCbxx0r
	3cHudoZvhbKI+T77uGgTBBhOKufDMyDcCfOu93r8NvoS3SnRYjne/ROql1d0z8X1YnfpXFwcbMH
	zxGa+Fnde4CU0GfT2G2XspMjiOvSpUZL0s4Hvi4SdS9m3Eeh32fnW50uEuoP/nSI40f6S8E9d1K
	djXtU4ABaoaH7g1uqOV6CN5Uzzz8ZscuU31fE5NXYCCm951HgBtk3pUjO7KT6j5+EJiJ23QGqd7
	U4gYstv7BvPaZfATDD4sQqUg3V4yZzQHJg6k6QZV+hFRFmJTH4/N0YBHNVWaLoEqqVCG8C1cNTP
	olkpg7K/f8jS8JVYBTPvGQyrN6ZBayE+eSDsupyY1HpyKFrnFzwSSHwgQ7l7IQEDXQsHNrFJ3Rd
	VPiLvXw74p5dycikFcP3yJ0x6unbYrBXkMoq9IejaVqXzqkjtXkT6dP+bQ87rMg7IFggMMYvRHl
	0uYApb+ATxFEhzt5POR5CUh4N05T7KgQHiO+cvDJaRZrmvHcVHNOWtZ0jiZHeDxDqN4GOxUQp+U
	soZzvKbcMSmsL+9Pnfk4CYOu7ICMHElOvCV9Pj7pe
X-Received: by 2002:a05:7301:6188:10b0:386:9f89:aa80 with SMTP id
 5a478bee46e88-389bc12c7d2mr2672164eec.0.1796835921527; Wed, 09 Dec 2026
 09:05:21 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Langston Barrett <langston@galois.com>
Date: Wed, 9 Dec 2026 12:05:08 -0500
X-Gm-Features: Aa3M54qfuXJxeJ7aJfxZzze2Y0qN0KvjV2WNdqpfCa5dYhlCFwCtJ2dmvYNzIhM
Message-ID: <CAJgWQApi88Ad7cPOFLLFgCc9pk0CURQ8K5KFpxHGZeujn-x7qg@mail.gmail.com>
Subject: bpf: tail call in interpreter results in OOB stack write
To: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, 
	memxor@gmail.com
Cc: bpf@vger.kernel.org
Content-Type: multipart/mixed; boundary="000000000000d31f200662367655"

--000000000000d31f200662367655
Content-Type: text/plain; charset="UTF-8"

Hi there -

This bug was discovered by an LLM, but this email is written by a
human. Following the security bug reporting guidelines, I'm treating
this as public. I have a reproducer available upon request.

Line numbers are relative to b83b037f934ea2bca81cc159e11e6814bb435ac7
in torvalds/linux on GitHub.

When an eBPF program performs a call, it must reserve sufficient stack
space for the callee. For dynamic tail calls, the kernel can't know
how much stack space is sufficient ahead of time. From fixups.c:

> If we tail call into other programs, we cannot make any assumptions since they can be replaced dynamically during runtime in the program array.

Thus, at fixups.c:2272 in `bpf_do_misc_fixups`, the verifier
conservatively sets `prog->aux->stack_depth = MAX_BPF_STACK`. However,
at 2782, the stack depth is reset to `subprogs[0].stack_depth`, which
may be smaller. This smaller size is used in
`bpf_prog_select_interpreter` at core.c:2645. This becomes the size of
an allocation made on the *kernel's own* stack to hold the eBPF stack,
so a normal eBPF stack write becomes an OOB kernel stack write.

Here's a snippet of the KASAN report:

BUG: KASAN: stack-out-of-bounds in ___bpf_prog_run+0x150c/0x39f0
Write of size 8 at addr [...] by task loader/35

The repro requires loading eBPF programs, which generally only an
administrator can do. However, if eBPF programs of the right shape are
loaded and attached to a listening socket as a socket filter, I
believe that the bug may be triggered remotely over the network. It
requires CONFIG_BPF_SYSCALL=y, CONFIG_BPF_JIT_ALWAYS_ON=n, and
net.core.bpf_jit_enable=0 to hit the interpreter path instead of the
JIT.

I've attached:

- A snippet of a log from a run of the reproducer against
4df3737acb8f5e3a8728d9669edfa0f738f7c05c (after 7.4.0-rc5) in QEMU,
full log available on request
- A simplistic candidate patch

It appears that this bug was introduced in v6.9-rc1 in
011832b97b311bb9e3c27945bc0d1089a14209c9.

Please let me know if there's any additional information I can
provide, or how I can improve my bug reports in the future. Thank you
for your hard work as maintainers!

- Langston

--000000000000d31f200662367655
Content-Type: text/plain; charset="US-ASCII"; name="public-kasan-excerpt.txt"
Content-Disposition: attachment; filename="public-kasan-excerpt.txt"
Content-Transfer-Encoding: base64
Content-ID: <f_mxgcyxv21>
X-Attachment-Id: f_mxgcyxv21

U2FuaXRpemVkIGV4Y2VycHQgZnJvbSBjb25zb2xlLmxvZyAobGluZXMgb21pdHRlZDsga2VybmVs
IGFkZHJlc3MgcmVkYWN0ZWQpLgpVbm1vZGlmaWVkIHVwc3RyZWFtIHg4Ni02NCBrZXJuZWwgNy40
LjAtcmM1KywgY29tbWl0CjRkZjM3MzdhY2I4ZjVlM2E4NzI4ZDk2NjllZGZhMGY3MzhmN2MwNWMu
ClRoZSBndWVzdCdzIHJvb3QgdXNlciBoYWQgYWxyZWFkeSBhdHRhY2hlZCBhbiBpbnRlcnByZXRl
ZCBzb2NrZXQgZmlsdGVyOwp0aGUgcmVwb3J0IGZvbGxvd2VkIGEgVURQIHBhY2tldCBzZW50IGZy
b20gdGhlIGhvc3QgdGhyb3VnaCBRRU1VIGZvcndhcmRpbmcuCgpCVUc6IEtBU0FOOiBzdGFjay1v
dXQtb2YtYm91bmRzIGluIF9fX2JwZl9wcm9nX3J1bisweDJiNjUvMHgzYjdmCldyaXRlIG9mIHNp
emUgOCBhdCBhZGRyIFtyZWRhY3RlZF0gYnkgdGFzayBrc29mdGlycWQvMC8xMAoKQ1BVOiAwIFVJ
RDogMCBQSUQ6IDEwIENvbW06IGtzb2Z0aXJxZC8wIE5vdCB0YWludGVkIDcuNC4wLXJjNSsgIzEg
UFJFRU1QVExBWlkKQ2FsbCBUcmFjZToKIDxUQVNLPgogX19fYnBmX3Byb2dfcnVuKzB4MmI2NS8w
eDNiN2YKIF9fYnBmX3Byb2dfcnVuNjQrMHhhMy8weGI5CiBza19maWx0ZXJfdHJpbV9jYXArMHgy
NTUvMHgzYTYKIHVkcF9xdWV1ZV9yY3Zfb25lX3NrYisweGI0LzB4Mjg1CiB1ZHBfdW5pY2FzdF9y
Y3Zfc2tiKzB4ZjgvMHgxMGYKIFtpbnRlcm1lZGlhdGUgcmVjZWl2ZS1wYXRoIGZyYW1lcyBvbWl0
dGVkXQogdmlydG5ldF9wb2xsKzB4NTllLzB4N2RiCiA8L1RBU0s+CgpUaGUgYnVnZ3kgYWRkcmVz
cyBiZWxvbmdzIHRvIHN0YWNrIG9mIHRhc2sga3NvZnRpcnFkLzAvMTAKIGFuZCBpcyBsb2NhdGVk
IGF0IG9mZnNldCA0MCBpbiBmcmFtZToKIF9fYnBmX3Byb2dfcnVuNjQrMHgwLzB4YjkKClRoaXMg
ZnJhbWUgaGFzIDIgb2JqZWN0czoKIFs0OCwgMTEyKSAnc3RhY2snCiBbMTQ0LCAyNDgpICdyZWdz
Jwo=
--000000000000d31f200662367655
Content-Type: application/octet-stream; name="tailcall-stack-depth.patch"
Content-Disposition: attachment; filename="tailcall-stack-depth.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_mxgbnopt2>
X-Attachment-Id: f_mxgbnopt2

ZGlmZiAtLWdpdCBhL2tlcm5lbC9icGYvZml4dXBzLmMgYi9rZXJuZWwvYnBmL2ZpeHVwcy5jCi0t
LSBhL2tlcm5lbC9icGYvZml4dXBzLmMKKysrIGIva2VybmVsL2JwZi9maXh1cHMuYwpAQCAtMjc2
NSw3ICsyNzY1LDggQEAgaW50IGJwZl9kb19taXNjX2ZpeHVwcyhzdHJ1Y3QgYnBmX3ZlcmlmaWVy
X2VudiAqZW52KQogCQlpbnNuKys7CiAJfQogCi0JZW52LT5wcm9nLT5hdXgtPnN0YWNrX2RlcHRo
ID0gc3VicHJvZ3NbMF0uc3RhY2tfZGVwdGg7CisJZW52LT5wcm9nLT5hdXgtPnN0YWNrX2RlcHRo
ID0gbWF4X3QodTMyLCBlbnYtPnByb2ctPmF1eC0+c3RhY2tfZGVwdGgsCisJCQkJCSAgICAgICBz
dWJwcm9nc1swXS5zdGFja19kZXB0aCk7CiAJZm9yIChpID0gMDsgaSA8IGVudi0+c3VicHJvZ19j
bnQ7IGkrKykgewogCQlpbnQgc3VicHJvZ19zdGFydCA9IHN1YnByb2dzW2ldLnN0YXJ0OwogCQlp
bnQgc3RhY2tfc2xvdHMgPSBzdWJwcm9nc1tpXS5zdGFja19leHRyYSAvIDg7Cg==
--000000000000d31f200662367655--
