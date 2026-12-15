Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=131.188.11.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333737;
	b=KoHsjMzbnbGygLpNAfG1SxXS6PZ0NN4Jynklkz/d0a6QK6SI2s8cQioslElroxpG9nse
	 lVNolPJBwNPLWKg4rhuTrdGEo9h5qoZqRHzIJhpAnGQWexy3CKIwMnd3Mo3mvnc2CQ/DE
	 zN4KIwusPHt5rRDWZI9My31q4zYo0cQYPc9Pir4XiZd6RsBXN0GnGg53xjWxCxDlnEq7T
	 EFcADV/yC3wNfnraaplpvaR2kj6vJwWR10ASQcV5rxmmXdleNgCejzwPuuuxVmBFB5X+i
	 L73qtFfAWvUHQBZ0dpY7mmtAVXTEGSVcnEk/JeNUyLdMTgp7h7fY/gizOgC/3VvvBEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333737;
	h=DMARC-Filter:DKIM-Signature:Received:X-Virus-Scanned:X-RRZE-Flag:
	 X-RRZE-Submit-IP:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HzNecwmSCbsy7GUhsvaeP1SGxgvgFSLF1ikIqh74mqg=;
	b=XHys0G6dX+Gy3ZS03EU+3S80GbwbmBQILJUDfsk2F5iVkZ9w3vGul3xGWQ+j33GZoUVn
	 yaEa675O6hgdk215wzIWof4j+VM9bTSnx/U9f3yRDMmCFtmyLP1kPD0hrIaQOwvTQvZKi
	 LAGeysHpONQynWgFHEo33vbQUDYKbVl/dCNSm5K1sOOW0sWWfZo7QUdHTDi+N9LuD5eu9
	 2N49l4ANnJWn413fzD8F/OuTOMrthapOkUNfq8den3xLdv9T/g8qBtljdqf4KBFJ/Yo66
	 rRUwa6n/e8OL4iQ2nKyD+ip06UcxkIp2nrJJwSCWOgFylLNeKnL1IpPaDS8y+5SdaVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fau.de;
	spf=pass smtp.mailfrom=fau.de;
	dkim=pass header.d=fau.de header.i=@fau.de header.a=rsa-sha256 header.s=fau-2021 header.b=t+ZkbNC1;
	arc=none smtp.remote-ip=131.188.11.21
Received: from mx-rz-2.rrze.uni-erlangen.de (mx-rz-2.rrze.uni-erlangen.de [131.188.11.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D92C606A31D;
	Tue, 15 Dec 2026 11:22:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D92C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fau.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fau.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fau.de header.i=@fau.de header.a=rsa-sha256 header.s=fau-2021 header.b=t+ZkbNC1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fau.de; s=fau-2021;
	t=1797333728; bh=HzNecwmSCbsy7GUhsvaeP1SGxgvgFSLF1ikIqh74mqg=;
	h=From:To:Cc:Subject:Date:From:To:CC:Subject;
	b=t+ZkbNC12PJH3gGP6ClziQF2G9oJx6epOB3aVsU1Wsi+gsJVPLIo8s/WWshhrscmG
	 OiwFCBKFkCLD1ePlDiEOdIER5irDtjj/0nX96s2EJpk3owGdu7j+wA4Ey1Ygx3znYI
	 SdlrgtCvVZlohXxQluq17XSf/Ttkmr14T9OlFRAlVPfwlDrjEpiqvIBTDUns2nKkDZ
	 FrrHe1zHlr6BxSpCBEt7l8iKis36olWmxv3bgWBhLwToXxe/r8VZP33rsBBptny18e
	 Ia0bvbx/0JAH3MPnWHJUS5w9qzzg23AHcWhrQQXCRmVQaUoO//scTdznVQfYeVr/kB
	 atMpdynzchqng==
Received: from mx-rz-smart.rrze.uni-erlangen.de (mx-rz-smart.rrze.uni-erlangen.de [IPv6:2001:638:a000:1025::1e])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-rz-2.rrze.uni-erlangen.de (Postfix) with ESMTPS id 4jpZQ84JCxzPkS2;
	Tue, 15 Dec 2026 12:22:08 +0100 (CET)
X-Virus-Scanned: amavisd-new at boeck1.rrze.uni-erlangen.de (RRZE)
X-RRZE-Flag: Not-Spam
X-RRZE-Submit-IP: 2001:620:618:5b8:2:80b3:0:90e
Received: from luis-tp.epfl.ch (unknown [IPv6:2001:620:618:5b8:2:80b3:0:90e])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: U2FsdGVkX1+nUpI2hpvuE5y3mW7dP9UfaLZf3wauhCA=)
	by smtp-auth.uni-erlangen.de (Postfix) with ESMTPSA id 4jpZQ558txzPm2G;
	Tue, 15 Dec 2026 12:22:05 +0100 (CET)
From: Luis Gerhorst <luis.gerhorst@fau.de>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Shuah Khan <shuah@kernel.org>
Cc: John Fastabend <john.fastabend@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	"David S . Miller" <davem@davemloft.net>,
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Luis Gerhorst <luis.gerhorst@fau.de>
Subject: [PATCH bpf 0/2] bpf: Reject a pointer as the offset register of BPF_LD_IND
Date: Tue, 15 Dec 2026 12:21:45 +0100
Message-ID: <20261215112147.1966114-1-luis.gerhorst@fau.de>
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

check_ld_abs() lets a program without allow_ptr_leaks use a pointer as
the source register of BPF_LD | BPF_IND. A socket filter then observes
on its own socket whether the load at (int)(src + imm) succeeds, which
reveals the low 32 bits of a kernel address. This needs CAP_BPF, or no
capability if kernel.unprivileged_bpf_disabled is 0.

Patch 1 rejects such a program with -EACCES, as the other pointer leak
checks do. Patch 2 adds a selftest, its unprivileged variant fails
without patch 1.

The problem was found by a research fuzzer for noninterference in BPF
programs.

Luis Gerhorst (2):
  bpf: Reject a pointer as the offset register of BPF_LD_IND
  selftests/bpf: Test a pointer as the offset register of BPF_LD_IND

 kernel/bpf/verifier.c                         |  6 +++++
 .../selftests/bpf/progs/verifier_ld_ind.c     | 22 +++++++++++++++++++
 2 files changed, 28 insertions(+)


base-commit: cbea40d5e08a7bd64f5527af71782f965f4f40b2
-- 
2.47.3

