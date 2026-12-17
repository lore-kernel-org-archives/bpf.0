Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520664;
	b=M2QBcSc+j3bK9RU7f4EeSuVgEYYztmPhtp1AEAWK/qx7J7op7AAjqk63B6Sk8I84iqJb
	 yIHmXsOZz3dkvOLDVouPnZHfH3bl+rQqKUAs7qWfKSlVlHY/F6ophSp6ZLaSUMmENtwAy
	 dyWYwttnPBKzKKsfRe72CqSu6dIx9ZYocXuPKdwnvV0zcz0gJ/EP1FrrcO/1DdBDrPStW
	 KDlTofrNQ41/ORNnJAuCn2gjFQNI3Iq4tpu4C66MDbmtq/48/HOGZVKMeMpG26TFajJC3
	 ROyUVg0vLir+jbXQAMjgUkn0n84U+t4j5SivDgsCEX+WdmKVmpp/P73VjmVQGBRMs3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520664;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Last-TLS-Session-Version;
	bh=6wcBeE8/yVJt04teK7xEDl+xw9ovT/ZJ7z3YBkowQZo=;
	b=Osaoa8i5ZkYGDXoypkZ2Jd4qrbH5oxsA/SL8GoS3ofJSwHbEVVXQbFaM87zSe9RfRDUC
	 An2ZwANpVA6Ilfk3jRr2g7aiWMjt43e7VRdffWYykbaj/Uo8ul+gfCm5JggVA4Ffc8mAd
	 kDQQE/k2nqhK/12uMUT45HIzf6G13i9/lc7itK9+tIffffSFOegvDzWiswf7WIp4nQcYp
	 EoJ+Ftk+6SttIEvnqmMebSPoP9guk/5+qA5UFz1Zab8uyB781L33Upx34oa1vPPcxg/Km
	 iqiFmtw/87Gujn+NuVLV3ojQFagr9RrmEoHOaSNSp/qhvLcXXSNu6Vcwv5s4wPOev6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=z3aaMHxu;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F066D606A331
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 15:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F066D606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=z3aaMHxu
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 77C384E4198B;
	Thu, 17 Dec 2026 15:17:41 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 4104C604ED;
	Thu, 17 Dec 2026 15:17:41 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1ABD1103C110D;
	Thu, 17 Dec 2026 16:17:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797520660; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=6wcBeE8/yVJt04teK7xEDl+xw9ovT/ZJ7z3YBkowQZo=;
	b=z3aaMHxuiLGdM14ss/TXQgNynI3h6+4Y1MonUVs3pihSu5PiVq3IpZnAdwwkQhv/YTEr7+
	3q4NW/PHbcCeGG8zlpBVxUxwQCnxlfTvLFb4IMs6oO56rO5OljbP+5CODvO4HF6LnIWzH+
	ICzx98q10Rtt2Y0XafTzDPMKeZ+9sMB9Xg1WG9DnQv5Joq4HYox1qYp1XfMKdkr20kF2de
	CPocO4+6+ummCPN/nzrr2E9do58QZWPpoT/YB5572qx/veD2A8Qkax5IqbM0BqZzTL6RCI
	UAwfymm2VhTgTRO9nkAnIU+AKfazU3eRbZ8GYmsSoX/JGVrQg0hl8LpKbWEtvQ==
From: =?utf-8?q?Alexis_Lothor=C3=A9_=28eBPF_Foundation=29?= <alexis.lothore@bootlin.com>
Subject: [PATCH bpf-next 0/8] samples/bpf: drop many kprobe-based samples
Date: Thu, 17 Dec 2026 16:17:22 +0100
Message-Id: <20261217-drop_kprobe_samples-v1-0-561ac9b1a3b9@bootlin.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMywrCMBAAf6Xs2YDZQ0B/RaRkm43GR7LsVimU/
 rtRj8Mws4KxFjY4Disov4uVVjv43QDTNdYLu5I6A+4xePTBJW0y3kUb8WjxKQ82FwnTgTAkyh5
 6Kcq5LL/rCUiyq7zMcP4be9GNp/k7hW37AKs+inGBAAAA
X-Change-ID: 20261216-drop_kprobe_samples-ab2d9b26dbf1
To: Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, Rong Tao <rongtao@cestc.cn>, 
 "Daniel T. Lee" <danieltimlee@gmail.com>
Cc: ebpf@linuxfoundation.org, 
 Bastien Curutchet <bastien.curutchet@bootlin.com>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, bpf@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Alexis_Lothor=C3=A9_=28eBPF_Foundation=29?= <alexis.lothore@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

Hello,
this series continues the migration/cleanup effort in the samples/bpf
directory, aiming to eventually get rid of it once everything is
properly covered in tools/testing/selftests/bpf. This series drops basic
tracing samples based on kprobes, as they are already quite extensively
covered by selftests.

Two samples are voluntarily excluded for now from this series:
- task_fd_query: the bpf selftests only cover the BPF_TASK_FD_QUERY
  command for tracepoints and raw tracepoints program. The sample goes
  further and also test kprobes and  uprobes. It does so while testing
  attachment to tracefs-based events, or perf-based events.
- spintest: it validates that bpf programs can execute correctly and
  that maps can be manipulated in a wide variety of contexts. While
  selftests cover large parts of the sample, they are lacking a few
  specific combinations that may be worth testing, like updating a map
  from a program running in an atomic context (eg: attached to spinlock)

Signed-off-by: Alexis Lothoré (eBPF Foundation) <alexis.lothore@bootlin.com>
---
Alexis Lothoré (eBPF Foundation) (8):
      samples/bpf: remove already dropped tests from gitignore
      samples/bpf: drop the trace_output sample
      samples/bpf: drop the tracex1 sample
      samples/bpf: drop the tracex3 sample
      samples/bpf: drop the tracex4 sample
      samples/bpf: drop the tracex5 sample
      samples/bpf: drop the offwaketime sample
      samples/bpf: drop the lathist sample

 samples/bpf/.gitignore          |  10 ---
 samples/bpf/Makefile            |  30 -------
 samples/bpf/lathist_kern.c      |  99 ----------------------
 samples/bpf/lathist_user.c      | 130 ----------------------------
 samples/bpf/offwaketime.bpf.c   | 141 -------------------------------
 samples/bpf/offwaketime_user.c  | 153 ---------------------------------
 samples/bpf/syscall_nrs.c       |  24 ------
 samples/bpf/trace_output.bpf.c  |  29 -------
 samples/bpf/trace_output_user.c | 105 -----------------------
 samples/bpf/tracex1.bpf.c       |  47 -----------
 samples/bpf/tracex1_user.c      |  50 -----------
 samples/bpf/tracex3.bpf.c       | 100 ----------------------
 samples/bpf/tracex3_user.c      | 183 ----------------------------------------
 samples/bpf/tracex4.bpf.c       |  54 ------------
 samples/bpf/tracex4_user.c      |  96 ---------------------
 samples/bpf/tracex5.bpf.c       |  93 --------------------
 samples/bpf/tracex5_user.c      |  98 ---------------------
 17 files changed, 1442 deletions(-)
---
base-commit: a003b9ddae7d517d52279bb0ccec45a986b618ed
change-id: 20261216-drop_kprobe_samples-ab2d9b26dbf1

Best regards,
--  
Alexis Lothoré (eBPF Foundation) <alexis.lothore@bootlin.com>

