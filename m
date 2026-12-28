Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798447779;
	b=cjPIFtxiaxqK0YwGt4kGoM5L4G6Jh9NHoBEyqlhHI1uCev2/pEzigksdv2rniCBaRLOF
	 6tMuBS3PzFE1O6dcuUhg9BBgBIoYrKuNF1cM1txgi48sPzy+IVuRhmLnUsCtI1yzXl7A6
	 Co4Bjgtl5cyzodRBG4h4t1D+68IAphYgmlepRPzZH34S5jRIBvk+o1F86uZVXgFDdifm+
	 exShrZWTPT7izDWPl5bH1fUV9zcbCEXqCovJ05Vb5AlwxqytelkapMMiiG36hBgtfdHLo
	 xiIJLQiVOF3Rczxy58q3c5gtQkFb+rP8ZUvvo7Fsr3HxTLMF3pAuiogM1BOb9pHWflQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798447779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x6sSeY0v7FVkzY8R2X5EJYPznywszx8ILrd7a7tiS08=;
	b=2r1T63M/BjQ7Y+EJt8dkoDYd6eMhf72PTL4vkr4xAnWRHpUaDo9qSaeYmpU0/YD3LPx8
	 RB4zt7r64W4yDjhDfpEznOk9NgtWyPQ3rr0d3SHIiufvIB0UjiInUM8d7LELt1NzunR4s
	 RGwYqazq3J0uOgE1w+WnTv6kdOiSL6s3xoEpVEWLhMJaUflbcEZxHFSf+UESrcx6Gr5Qe
	 b+o6xM891YuT3G2wleB1RWxI5v6CrtEuElxrgy+UgUmF1oEFfq6ckKAE28JtOvBARyDZB
	 Ek1st5mqNor50oX+YSyTiUDGe1fjhAPLKMHAvf8zHjREzzoYsUHEMKWXrnH+KIny7cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cbcicada.com;
	spf=pass smtp.mailfrom=cbcicada.com;
	dkim=pass header.d=cbcicada.com header.i=@cbcicada.com header.a=rsa-sha256 header.s=google header.b=KqdJgTYO;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 770C3606A682
	for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 08:49:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 770C3606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cbcicada.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cbcicada.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cbcicada.com header.i=@cbcicada.com header.a=rsa-sha256 header.s=google header.b=KqdJgTYO
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-86621a2b4b8so2484771a34.1
        for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 00:49:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cbcicada.com; s=google; t=1798447777; x=1799052577; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=x6sSeY0v7FVkzY8R2X5EJYPznywszx8ILrd7a7tiS08=;
        b=KqdJgTYOt5R8gIbYnpdA7YC+lLFuwpkyLi4fTBqkPiTUE+JrdAMVxf+hPsRgOIqTym
         ZszhO9t8hTNov6hHjWWvlD0juSiSrfPALy99EqG128BkfTZ6s3ZQqsx43OLY95Cu36VO
         Gm9NxZGZqIVyQUwN5bzipW0hu9I5w/WT05r36KByVvThojdqfg6LACQtGuKATs6E4cyD
         se05PvwxxFNtF1TOefIlgm9axJ/221HxCF3E3vpTHgxVCjZuLeyS7dLs8cmT/ek2Rwmz
         lMb+HrM8TbtEFPGZbZSGfxVep3X0bgksDmRAH6Q/aqdSwqpTlXXAkt4/eaNpkjsLVlOh
         8fGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798447777; x=1799052577;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x6sSeY0v7FVkzY8R2X5EJYPznywszx8ILrd7a7tiS08=;
        b=p43/AwZ1pAfiyQq36Aklr4ZCcy64cPw4AHqUe7tfiK4EUHXBUhLpzXhQSIDYhgAAeT
         5z2U3e0kZdLS1hnPrwZJq28/cc+VeqhmVF/bB0HxjG/LQuez6dGkh08AU9S9EDKjO21N
         sZFp1xdo1GFJY0i3q0Fawb5fAhuaNk1RVaELQxZM5GYWsSp8erpoPl1ruY2VM7wfGaLL
         CL9SfBV0ZtnBbsLEOnqfME05GbBfAI8O3YTrNeFvc607bgaeFt2fZ/Dd0bRZRiu+ULo9
         rxjdna0qauBdQuGMCuk5lgEdVM7G/cLmPoBzSxN3rhNs4gU7QXBfFtM5rnHVj18QVZzs
         jfMQ==
X-Forwarded-Encrypted: i=1; AL+hErEZs+XOnVTBpG8ORpAhzz7Jxv/QOelkC3U8ZBG7lyTDydFqlzqjWHHgbAHAjFRXOYFDz0c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkoeG8z6i1F3dZysJ4B9aZ31+30ZSjirO8nfiTlkBn2KOdZjtd
	kVBUEkGoM66qsODK+G4G8taWVicgFGQnDWAE6uAjym8wZ8WMiLHcjakti/he2e26JVt6
X-Gm-Gg: AZFdTZePAeub5TislnKp8vl48i1jB5Emozx0+2lpwYTMwatLeLoQBBTmZZT/fG/DzB+
	cyKn6G948VUxTla2yCqXJr3N7GVlE0m859r2JHzMZnMkZBtlScfzY8/OvFjot7tsSZMcV06WJX8
	dpT7W1MCQJe5iNsuyzMzYWGaBVhaCczdtAVLt7lSnsMUJn2Xc7PPXayUhgqBrDsMFp7F2uBMFHB
	SKlYrW2zrRgtQA3qftRYjb//ByS7qTOcC2SwkzwtGdtZR8PGQvGVs1Fd291C9aOhCm7MeO19Kw9
	VCzZw5R5AMKh3ZElz1LgPBdEma1JBQYSEOgT8bGo8ZnmvYHGzbQkWP7MY6j7/Q/6h3jANipnF2j
	vcLDFVjW2Z/XxZG/wvbyRLI3wA8/OfPddBRP4S2W6IZi//I2lNYXiO0BMZcTPWU9cbtPezZKzFq
	qSAuXTrOg8eJ6q/kBerDixbZoHQPtL03LiaNo3MnptQP6nxXubtZtwFUMCMnbAyIRD0UrLTQ8+q
	d7LvggIabn+5nDtV6hOvbCU01QZCLwIbT8niMYAQOATGQv4JY7d0o4lohAygkxU0v+nZP+Sv+ib
	lLNXUd31OIZpzsb61RrgQKuqy3PDTeWeneV0T2FvlJFB6u+Cx9uJ+DSXT6mEakb/5jelwJ8M9Bc
	27g4=
X-Received: by 2002:a05:6830:2707:b0:85e:f43c:48ac with SMTP id 46e09a7af769-86684074522mr17083171a34.17.1798447777198;
        Mon, 28 Dec 2026 00:49:37 -0800 (PST)
Received: from fedora (sigpwny-purple3.acm.illinois.edu. [192.17.239.79])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8685088346bsm4430779a34.25.2026.12.28.00.49.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 00:49:36 -0800 (PST)
From: Henry Qiu <linux@cbcicada.com>
To: linux-integrity@vger.kernel.org
Cc: linux@cbcicada.com,
	Mimi Zohar <zohar@linux.ibm.com>,
	Roberto Sassu <roberto.sassu@huawei.com>,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
	Eric Snowberg <eric.snowberg@oracle.com>,
	Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	linux-kernel@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	bpf@vger.kernel.org
Subject: [RFC PATCH] ima: measure BPF program load attempts as critical data
Date: Mon, 28 Dec 2026 02:48:16 -0600
Message-ID: <20261228084816.60894-1-linux@cbcicada.com>
X-Mailer: git-send-email 2.98.0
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

BPF programs can change kernel behavior at runtime, yet the IMA
measurement list contains no record of BPF program load attempts.
An attestation verifier cannot tell from the list which instructions
were submitted or whether BPF verified a signature for them.

This patch records the instruction digest and signature verdict at the
existing security_bpf_prog_load() hook. The digest uses IMA's configured
hash algorithm. Loads rejected before this hook, including those that fail
signature verification, are not recorded. The hook runs before the BPF
safety verifier, so the verifier can still reject a program after IMA
records the load attempt. The measurement uses only data already
available at this hook so that no changes to BPF are needed.

Hashing the instructions directly would make the digest depend on
transient FD numbers for some programs, as two loads of the same
program can refer to the same map or BTF object through different FDs.
bpf_prog_calc_tag() already clears map FDs when computing the program
tag. IMA applies the same principle when measuring instructions: it
hashes a copy with direct map FDs set to zero. For BTF references, zero
is reserved for vmlinux, so IMA preserves zero and sets every nonzero
BTF FD to one. All other instruction bytes, including map-value offsets
and FD-array indices, are unchanged.

When the hook runs, IMA records the event as "bpf_load" if the policy
selects it for measurement. Since BPF events are critical data, the rule
"measure func=CRITICAL_DATA" covers them, as does the
ima_policy=critical_data boot option. To select only BPF events, use
"measure func=CRITICAL_DATA label=bpf".

For example, the most recent bpf_load payload can be decoded with:

  log=/sys/kernel/security/integrity/ima/ascii_runtime_measurements
  grep ' bpf_load ' "$log" | tail -n 1 | cut -d' ' -f6 | xxd -r -p; echo

For a cgroup egress program whose signature was verified using a key
in the .bpf keyring, the decoded version 1 ima-buf payload is:

  version=1;name=egress_filter;prog_type=8;expected_attach_type=1;
  insn_digest=sha256:<hex>;sig=verified;keyring=bpf;

Program and expected attach types are recorded as numeric UAPI values.
For a caller-supplied key or keyring, the record includes its resolved
serial:

  sig=verified;keyring=user;keyring_serial=12345;

To generate a reference value for the insn_digest field shown above, use
the instruction array the loader is about to submit via the bpf()
syscall with the BPF_PROG_LOAD command, after any relocations.
Normalize its FD operands as described above, then hash the array with
IMA's configured algorithm.

Two limitations are worth noting for signed BPF loaders. First, the
signature verdict applies only to the program being loaded. If a signed
loader submits a child without its own signature, the child is recorded
as sig=unsigned.

Second, the instruction digest does not cover map contents. When a
signed BPF program binds frozen, exclusive array maps through fd_array,
its signature also covers their value bytes, but the existing hook does
not expose those bytes to IMA.
A future BPF change could expose their digest so that measurements could
distinguish programs with identical instructions but different signed
map data.

The broader IMA-BPF prototype, including appraisal and revocation, was
presented at the 2026 Linux Plumbers Conference.

Link: https://lpc.events/event/20/contributions/2591/
Signed-off-by: Henry Qiu <linux@cbcicada.com>
---
 security/integrity/ima/Makefile   |   1 +
 security/integrity/ima/ima.h      |   8 ++
 security/integrity/ima/ima_bpf.c  | 141 ++++++++++++++++++++++++++++++
 security/integrity/ima/ima_main.c |   1 +
 4 files changed, 151 insertions(+)
 create mode 100644 security/integrity/ima/ima_bpf.c

diff --git a/security/integrity/ima/Makefile b/security/integrity/ima/Makefile
index b376d38b4ee6..6d4585ecabb8 100644
--- a/security/integrity/ima/Makefile
+++ b/security/integrity/ima/Makefile
@@ -8,6 +8,7 @@ obj-$(CONFIG_IMA) += ima.o ima_iint.o
 
 ima-y := ima_fs.o ima_queue.o ima_init.o ima_main.o ima_crypto.o ima_api.o \
 	 ima_policy.o ima_template.o ima_template_lib.o
+ima-$(CONFIG_BPF_SYSCALL) += ima_bpf.o
 ima-$(CONFIG_IMA_APPRAISE) += ima_appraise.o
 ima-$(CONFIG_IMA_APPRAISE_MODSIG) += ima_modsig.o
 ima-$(CONFIG_HAVE_IMA_KEXEC) += ima_kexec.o
diff --git a/security/integrity/ima/ima.h b/security/integrity/ima/ima.h
index b502854f28ee..1aa22d3b92f1 100644
--- a/security/integrity/ima/ima.h
+++ b/security/integrity/ima/ima.h
@@ -278,6 +278,14 @@ void ima_load_kexec_buffer(void);
 static inline void ima_load_kexec_buffer(void) {}
 #endif /* CONFIG_HAVE_IMA_KEXEC */
 
+#ifdef CONFIG_BPF_SYSCALL
+void __init init_ima_bpf_lsm(const struct lsm_id *lsmid);
+#else
+static inline void __init init_ima_bpf_lsm(const struct lsm_id *lsmid)
+{
+}
+#endif
+
 #ifdef CONFIG_IMA_MEASURE_ASYMMETRIC_KEYS
 void ima_post_key_create_or_update(struct key *keyring, struct key *key,
 				   const void *payload, size_t plen,
diff --git a/security/integrity/ima/ima_bpf.c b/security/integrity/ima/ima_bpf.c
new file mode 100644
index 000000000000..836b7ee4b0a0
--- /dev/null
+++ b/security/integrity/ima/ima_bpf.c
@@ -0,0 +1,141 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include <linux/filter.h>
+#include <linux/ima.h>
+#include <linux/lsm_hooks.h>
+#include <linux/seq_buf.h>
+#include <linux/slab.h>
+#include <linux/string.h>
+
+#include "ima.h"
+
+#define IMA_BPF_RECORD_VERSION 1U
+
+static const char *ima_bpf_keyring_name(enum bpf_sig_keyring keyring)
+{
+	switch (keyring) {
+	case BPF_SIG_KEYRING_BUILTIN:
+		return "builtin";
+	case BPF_SIG_KEYRING_SECONDARY:
+		return "secondary";
+	case BPF_SIG_KEYRING_PLATFORM:
+		return "platform";
+	case BPF_SIG_KEYRING_BPF:
+		return "bpf";
+	case BPF_SIG_KEYRING_USER:
+		return "user";
+	default:
+		return "unknown";
+	}
+}
+
+static struct bpf_insn *ima_bpf_normalized_copy(const struct bpf_prog *prog)
+{
+	struct bpf_insn *copy;
+	unsigned int i;
+
+	copy = kvmemdup(prog->insnsi, bpf_prog_insn_size(prog),
+			GFP_KERNEL_ACCOUNT);
+	if (!copy)
+		return NULL;
+
+	for (i = 0; i + 1 < prog->len; i++) {
+		struct bpf_insn *insn = &copy[i];
+
+		if (insn->code != (BPF_LD | BPF_IMM | BPF_DW) ||
+		    insn[1].code || insn[1].dst_reg || insn[1].src_reg ||
+		    insn[1].off)
+			continue;
+
+		switch (insn->src_reg) {
+		case BPF_PSEUDO_MAP_FD:
+		case BPF_PSEUDO_MAP_VALUE:
+			insn->imm = 0;
+			break;
+		case BPF_PSEUDO_BTF_ID:
+			/* Keep zero for vmlinux; set any supplied FD to one. */
+			if (insn[1].imm != 0)
+				insn[1].imm = 1;
+			break;
+		}
+	}
+
+	return copy;
+}
+
+/**
+ * ima_bpf_prog_load() - Measure a BPF program load attempt as critical data
+ * @prog: BPF program being loaded
+ * @attr: BPF load attributes
+ * @token: BPF token used for the load, or NULL
+ * @kernel: true if the load originated in the kernel
+ *
+ * If selected by IMA policy, record the FD-normalized instruction digest and
+ * the BPF signature verdict. The verifier can still reject the program.
+ *
+ * Return: Always 0.
+ */
+static int ima_bpf_prog_load(struct bpf_prog *prog, union bpf_attr *attr,
+			     struct bpf_token *token, bool kernel)
+{
+	/* Allow 256 bytes for the other fields and the algorithm name. */
+	DECLARE_SEQ_BUF(data, 256 + 2 * IMA_MAX_DIGEST_SIZE);
+	const struct bpf_prog_aux *aux = prog->aux;
+	struct ima_max_digest_data hash;
+	struct ima_digest_data *hash_hdr =
+		container_of(&hash.hdr, struct ima_digest_data, hdr);
+	struct bpf_insn *copy;
+	int rc;
+
+	/* IMA initializes hashing before activating its policy. */
+	if (!ima_policy_flag)
+		return 0;
+
+	copy = ima_bpf_normalized_copy(prog);
+	if (!copy)
+		return 0;
+
+	hash_hdr->algo = ima_hash_algo;
+	rc = ima_calc_buffer_hash(copy, bpf_prog_insn_size(prog), hash_hdr);
+	kvfree(copy);
+	/* On a hash error, skip measurement without denying the load. */
+	if (rc)
+		return 0;
+
+	/* Construct the bpf_load measurement payload. */
+	seq_buf_printf(&data, "version=%u;", IMA_BPF_RECORD_VERSION);
+	seq_buf_printf(&data, "name=%s;prog_type=%u;expected_attach_type=%u;",
+		       aux->name, prog->type, prog->expected_attach_type);
+	seq_buf_printf(&data, "insn_digest=%s:%*phN;",
+		       hash_algo_name[hash_hdr->algo], hash_hdr->length,
+		       hash_hdr->digest);
+	switch (aux->sig.verdict) {
+	case BPF_SIG_UNSIGNED:
+		seq_buf_puts(&data, "sig=unsigned;");
+		break;
+	case BPF_SIG_VERIFIED:
+		seq_buf_printf(&data, "sig=verified;keyring=%s;",
+			       ima_bpf_keyring_name(aux->sig.keyring_type));
+		if (aux->sig.keyring_type == BPF_SIG_KEYRING_USER)
+			seq_buf_printf(&data, "keyring_serial=%d;",
+				       aux->sig.keyring_serial);
+		break;
+	default:
+		seq_buf_puts(&data, "sig=unknown;");
+	}
+
+	if (WARN_ON(seq_buf_has_overflowed(&data)))
+		return 0;
+
+	ima_measure_critical_data("bpf", "bpf_load", data.buffer,
+				  seq_buf_used(&data), false, NULL, 0);
+	return 0;
+}
+
+static struct security_hook_list ima_bpf_hooks[] __ro_after_init = {
+	LSM_HOOK_INIT(bpf_prog_load, ima_bpf_prog_load),
+};
+
+void __init init_ima_bpf_lsm(const struct lsm_id *lsmid)
+{
+	security_add_hooks(ima_bpf_hooks, ARRAY_SIZE(ima_bpf_hooks), lsmid);
+}
diff --git a/security/integrity/ima/ima_main.c b/security/integrity/ima/ima_main.c
index fed80da3ee09..74034469f5f9 100644
--- a/security/integrity/ima/ima_main.c
+++ b/security/integrity/ima/ima_main.c
@@ -1386,6 +1386,7 @@ static int __init init_ima_lsm(void)
 	ima_iintcache_init();
 	security_add_hooks(ima_hooks, ARRAY_SIZE(ima_hooks), &ima_lsmid);
 	init_ima_appraise_lsm(&ima_lsmid);
+	init_ima_bpf_lsm(&ima_lsmid);
 	return 0;
 }
 
-- 
2.98.0

