Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798732906;
	b=0FXF47i1g1NVTTB6PvR2/drgWrsYh7rnZrokRBFWmFFlsca3VVRFwOoNGyX+5HnZILjn
	 6yOzaYV0zVJTNw9sZz12r4wbfWkX9RT1KwO20OMr0oMf21+EO/IbCBuZUAlUL03S1Yxv7
	 D2SSdvid/LXOYMq8hDf6owHi1X1FBgkke9MFZDoNQplQLahY3QtOHI0gW4yJ5+Er3myP2
	 Fi6P/SBg3P9KjmHyvKFsYVSMzuswJabDpP3owgh33nRaA6g4Ro9EDiH5zfyIAEWpDEP3H
	 RPIzl5UQDsmhH2C6/j4lFDeJTGPuWvLU8S8i/mxaXcoQ7prujfchLZeJfxv6UBaUIww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798732906;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=zK72/9aFCyNXxHnRM9ktX3ZIfU6CtTCM1UglPLDojqo=;
	b=4h4eOMfUF9YIQebJJipgoAVZygYgDGUEj+9vWQ65FfIjcUdlbQBbMT3j8pWRAz6QdBaU
	 nNRifF9HquqjIspBxwdKzrXY1shfoZAAi5Vxn+9X+GfhSyo7AZUllPj1cvgbLf8Vza4Y3
	 DxORIZiZzLsnRduXQsPxOkcu5LDdZWQK+kDGnmistD7OYI94+OwV5/kkWzVzTTyrR8apx
	 0Od6n934t+UHPfbFw6meBYht+qYv6IyrN67j1yHqqgtz0FVycJeOG3YP+gqZTN1T1RI5N
	 AsDwS269xhB5S1y5j+2dF0bgOKNEiRKeIbeJh+qplEJ3KJJItXSBawVoEx+XUEFUNPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pm.me;
	spf=pass smtp.mailfrom=pm.me;
	dkim=pass header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=rewEINz0;
	arc=none smtp.remote-ip=79.135.106.28
Received: from mail-10628.protonmail.ch (mail-10628.protonmail.ch [79.135.106.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9042E606A31F;
	Thu, 31 Dec 2026 16:01:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9042E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pm.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pm.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pm.me header.i=@pm.me header.a=rsa-sha256 header.s=protonmail3 header.b=rewEINz0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pm.me;
	s=protonmail3; t=1798732901; x=1798992101;
	bh=zK72/9aFCyNXxHnRM9ktX3ZIfU6CtTCM1UglPLDojqo=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=rewEINz0EmGYm74iA4gK6gcLtdgHTIJU8TA3lN9Glkd+LxAQahURi5npKbqRLK6Hr
	 PN+ha7hb+v3PejhWcc+Lwc8BKMvKaC52ZXJ+VpvUea2s5pOIRa7sDpFY5D3hqLpiLL
	 F7EGqdsDl0ylYBko22/iEBoSirBYAN+MqidoFdap2cKEKOb/mK1WtXvuL4PnGFpCtA
	 +EWQOQVn1+08S+Sowlb9BGGaxVwtdW4k5xo2dvcjP5DcKhGPpWWIhzIOCL3CsIBatY
	 lxFisx7Ra5VuDsUuuKDRJA9xjp2VAXsJ1Mdcc2fA4lr5g5XScnuPGWPfveZooP2Wd7
	 oSCB4+imsYXjg==
Date: Thu, 31 Dec 2026 16:01:32 +0000
To: bpf@vger.kernel.org
From: Ananta Srikar Puranam <anantasrikar@pm.me>
Cc: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev, shuah@kernel.org, linux-kselftest@vger.kernel.org, swarn.priya@wsu.edu, basavesh.shivakumar@wsu.edu, Ananta Srikar Puranam <anantasrikar@pm.me>
Subject: [PATCH bpf-next 0/2] libbpf: Keep the verifier log terminated after patching it
Message-ID: <20261231160020.264536-1-anantasrikar@pm.me>
Feedback-ID: 205594559:user:proton
X-Pm-Message-ID: 37354cad9599e1815a181e8b31c197d39e4153d0
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

When a program fails to load because of a failed CO-RE relocation, a
missing map or a missing kfunc, libbpf rewrites the verifier log. If the
new log does not fit in the caller's buffer, it is cut off without a
terminating zero, so a caller that prints the log also prints the
memory after the buffer. This happens in normal builds, without
sanitizers. Patch 1 puts the zero back. Patch 2 makes the log_fixup
selftest check for it.

Tested on bpf-next 204d9a62039b (kernel and libbpf), x86_64, in a
QEMU/KVM guest:
- A program with a map whose autocreate is disabled, and one with a
  failed CO-RE relocation, loaded with log buffers of every size from
  16 to 700 bytes, each followed by an unrelated string, with libbpf
  built without sanitizers. Without patch 1, printing the log also
  prints that string whenever the log is cut off (157-605 and 154-308
  bytes). With patch 1, never.
- test_progs -t log_fixup: with patch 2 alone,
  bad_core_relo_trunc_partial fails the new check and the other five
  subtests pass. With patch 1, all six pass.
- All of test_progs (with DENYLIST), test_verifier and test_maps, on an
  LLVM-built kernel with bpf_testmod, with and without the series:
  test_verifier (793 passed) and test_maps pass on both. test_progs
  gives the same results on both, except stacktrace_build_id and
  timer_lockup, which are flaky without the series too
  (stacktrace_build_id passed 7 of 10 runs on each). I did not run the
  no_alu32 and cpuv4 flavors.

My team at Washington State University, Dr. Swarn Priya and Dr. Basavesh
Ammanaghatta Shivakumar (both Cc'd), and I found this bug with a
differential fuzzer for linkers and loaders that we built. Claude (an AI
assistant) helped me reduce the case, write the patches and draft the
messages. I reviewed and tested them as described above.

Ananta Srikar Puranam (2):
  libbpf: Keep the verifier log terminated after patching it
  selftests/bpf: Check that the fixed up verifier log stays terminated

 tools/lib/bpf/libbpf.c                             | 7 +++++++
 tools/testing/selftests/bpf/prog_tests/log_fixup.c | 4 ++++
 2 files changed, 11 insertions(+)

--=20
2.98.0


