Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=131.188.11.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333948;
	b=n99QvtFh/vAJeV8ECeKxdYciokVqNaO9l4tKS9Uxa90N/vonPDEO0V9pl0zUJu7Kf2F6
	 PfSyTPdE9hL+U8bLwTznq6QNzjwI5AnvpEqnNOoxpW4LMWcnTEcMgZ/lA7+gMcaf5VbgU
	 tIuJQNPegG6K06nA+MSjaaQATnKR53QIotcyc1RvrVtAUJSD3GB/RI+sdspXzltiR761/
	 tplQorgo3OG4bdL9fp83HU0eQU8nSP1Cc25c6yanYsuZN/KBZNirb4QzLeiWmo9HnW/3m
	 wwO6pG8b4crqJDZkZg06qDL2qpScHfcRyEN/Ems4Ruv5AK6hlsND2ubHQ9vu8pQ898g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333948;
	h=DMARC-Filter:DKIM-Signature:Received:X-Virus-Scanned:X-RRZE-Flag:
	 X-RRZE-Submit-IP:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=spZj0eES1Dp1etV4w4wI3GI046zec2bMAYSlbKkRNfo=;
	b=GFtOq7OOvqse6YnVjEjIQLrvmKSZvyR7NcUjKkMQGkmxcnWC5OvURqPIqOdP4042BpPA
	 fOXEOkBGXv4KjtCOdTxJ0g7vE6OKVSh9Agu8TFBUWB1pg9EfwtLFMARsGFpe9V/9zdQH1
	 T90wSgeybtVNogaeFF0WTFCSaOQ7X0WKQnwR2cTibHVwEyIYyx8f+3LuYyeo6W/qDxZ6b
	 9pKYxWCBzO68wvB6jWhO1uoOL3xO2ENqglyD8dnePe4P0cIlQXJfOUJF3Hk/fz71/XfUM
	 HhjTgFreltxy9WIjHSyJ2+zYW8r6Lh3aEb5Ql8Mwv/+L95zR4IiXI4+ASn5TYRfNqng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fau.de;
	spf=pass smtp.mailfrom=fau.de;
	dkim=pass header.d=fau.de header.i=@fau.de header.a=rsa-sha256 header.s=fau-2021 header.b="YJybS/3M";
	arc=none smtp.remote-ip=131.188.11.22
Received: from mx-rz-3.rrze.uni-erlangen.de (mx-rz-3.rrze.uni-erlangen.de [131.188.11.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB919606A33C;
	Tue, 15 Dec 2026 11:25:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB919606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fau.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fau.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fau.de header.i=@fau.de header.a=rsa-sha256 header.s=fau-2021 header.b=YJybS/3M
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fau.de; s=fau-2021;
	t=1797333939; bh=spZj0eES1Dp1etV4w4wI3GI046zec2bMAYSlbKkRNfo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From:To:CC:
	 Subject;
	b=YJybS/3MEByFNvb2JnnXU59k5Xn4v93Frt1zYsNaDRnm8V/gtEXnmlQpfwpYVMnmW
	 A18RvOiu1HFeARNYSKsDEpsGHAZEgIWd8EFf6Vxy8NBKDQw7HVvh3yKYwSjisif06Y
	 M2CgfrX/it0eCfzN5hVEzIQVsT7mxxgA7kVYIBm4TW0ESaLqMW8cyrZUD4rllfZBGQ
	 bafl1HLU9mjVwsr18KQzzghpOrSoUqT/kXRc/OseKzvGI/bdDInpUHkS5d8M3IX8wm
	 iOhboCQu6zfJ1NXAAnIVeLdfLCLOS0QfieECrjc6MtlRn9Sr2yeicvcBh2NpxD76Fp
	 9FOxmH6hqH3DA==
Received: from mx-rz-smart.rrze.uni-erlangen.de (mx-rz-smart.rrze.uni-erlangen.de [IPv6:2001:638:a000:1025::1e])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-rz-3.rrze.uni-erlangen.de (Postfix) with ESMTPS id 4jpZVC3hVLz20j0;
	Tue, 15 Dec 2026 12:25:39 +0100 (CET)
X-Virus-Scanned: amavisd-new at boeck5.rrze.uni-erlangen.de (RRZE)
X-RRZE-Flag: Not-Spam
X-RRZE-Submit-IP: 2001:620:618:5b8:2:80b3:0:90e
Received: from luis-tp.epfl.ch (unknown [IPv6:2001:620:618:5b8:2:80b3:0:90e])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: U2FsdGVkX1/Yi/yh2iR/H05w5xYLSTdUBTZREqYTK0M=)
	by smtp-auth.uni-erlangen.de (Postfix) with ESMTPSA id 4jpZV808kTz20sk;
	Tue, 15 Dec 2026 12:25:35 +0100 (CET)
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
Subject: [PATCH bpf 1/2] bpf: Reject a pointer as the offset register of BPF_LD_IND
Date: Tue, 15 Dec 2026 12:21:46 +0100
Message-ID: <20261215112147.1966114-2-luis.gerhorst@fau.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215112147.1966114-1-luis.gerhorst@fau.de>
References: <20261215112147.1966114-1-luis.gerhorst@fau.de>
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

Leaking kernel addresses to programs without CAP_PERFMON is generally
disallowed. For example, the verifier rejects a store of a pointer
into a map, the context or the packet, a partial copy of a pointer,
and a pointer as the offset argument of bpf_skb_load_bytes().
However, check_ld_abs() only requires that the source register of
BPF_LD | BPF_IND is readable, so the following passes:

  0: (bf) r6 = r1
  1: (48) r0 = *(u16 *)skb[r10 + 4096]
  2: (b7) r0 = 65535
  3: (95) exit

bpf_gen_ld_abs() passes (int)(src + imm) to
bpf_skb_load_helper_16_no_cache() and returns 0 from the current
function if the load fails. A socket filter that returns 0 drops the
packet. A user with CAP_BPF, or an unprivileged user if
kernel.unprivileged_bpf_disabled is 0, can attach such a filter to
its own socket and send packets to it. The packets that arrive show
for which imm the low 32 bits of src + imm are a valid offset for the
load. This leaks the low 32 bits of the address of the kernel stack,
of a map value or of the skb. In a KVM guest, a linear search over
imm needed between 108 and 11055 program loads and packets and less
than 2 seconds to recover each of them.

Prevent this by checking the source register for pointer types, as
the other checks do.

Fixes: 1be7f75d1668 ("bpf: enable non-root eBPF programs")
Assisted-by: Claude:claude-mythos-5-2
Signed-off-by: Luis Gerhorst <luis.gerhorst@fau.de>
---
 kernel/bpf/verifier.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 85fec1f38927..8d07857b6071 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -19411,6 +19411,12 @@ static int check_ld_abs(struct bpf_verifier_env *env, struct bpf_insn *insn)
 		err = check_reg_arg(env, insn->src_reg, SRC_OP);
 		if (err)
 			return err;
+
+		if (is_pointer_value(env, insn->src_reg)) {
+			verbose(env, "R%d leaks addr as packet offset\n",
+				insn->src_reg);
+			return -EACCES;
+		}
 	}
 
 	err = check_ptr_off_reg(env, &regs[ctx_reg], ctx_reg);
-- 
2.47.3

