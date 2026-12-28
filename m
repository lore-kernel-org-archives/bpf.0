Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453618;
	b=MI9mxZMVD3n6NNMPkMWLSplltB27RFQ74+9GAvwRYYvU3dQe1FfZXqCWAgf9W/HqTIlr
	 Q5dNYJoozctCSn2Co9U3f6IodJzptDkffka44rO6CuZsMxUWCMsEzIOe6I09tVwtcW6KM
	 zo3MvIOXMkr8IqKP40BkKOM+CJpSlJSaZ6erWS5VWiVLXLGrTf1WA5PJQvEYQxqJ3acx8
	 z8bmwijs8KmsdjYVrRYPY8beJlzPwy2+Zm0QSYy2EpwdgWxd8pFfEvi1aVaeSolkpx4Hu
	 y8En1613rfb2KeJWmVc+/uiyGREeTo/EyeHCSxS4AJQkhoKMLyvz04/JNw9i0zsVYUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453618;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Qe1s0oIo4eQ9cqvsdEV6q6fztEtb44fOPBPTpaXYrqI=;
	b=eGp+bMpzPdI1P0FK60V/LrzDj4blDjg2OAZnDL34VDzPhs6X3PR+E0EUIpXji0Ut10n4
	 bZOLBJ05gh0IO/NOXdHC3o3JYrXA0sNgxeSGOU5h4jyT1QNaX5PwdDxcstTlWti5Jy+mq
	 4o2+rGutC5rK0GlWOJse8Dlcuic6gmFOO6E85cl6oGpfIsl73q92/lAZKfoxTjjwDtQ70
	 lI1uTrltcSAhCWiJKlMZbLoRybfvb899J8u5j/+Djh4Ce2IZrnv5TGvn0cP+wo6FJNdwK
	 9OByoqhdQFuwED1AbyBJcJd7B/6YM0dKzLh5N+P7uem8Q0FW94TZeBCDYgdULS2o75g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D626E606A31F;
	Mon, 28 Dec 2026 10:26:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D626E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 31b1322802a911f29a56ed5b684f684d-20261228
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:6db1ed91-5b62-498a-904c-dd6f65587427,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:6b6a66df3f6e1e85d133e465af04ee6a,BulkI
	D:nil,BulkQuantity:0,SF:102|136|850|865|898,TC:nil,Content:0|15|50|99,EDM:
	-3|-100,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,O
	SA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 31b1322802a911f29a56ed5b684f684d-20261228
X-User: lianyangyang@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <lianyangyang@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 430588534; Mon, 28 Dec 2026 18:26:50 +0800
From: Yangyang Lian <lianyangyang@kylinos.cn>
To: Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: Ihor Solodrai <ihor.solodrai@linux.dev>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yangyang Lian <lianyangyang@kylinos.cn>
Subject: [PATCH bpf-next] libbpf: Add LoongArch USDT argument parsing support
Date: Mon, 28 Dec 2026 18:26:09 +0800
Message-Id: <20261228102609.712598-1-lianyangyang@kylinos.cn>
X-Mailer: git-send-email 2.25.1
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

libbpf's USDT support has arch-specific calc_pt_regs_off() and
parse_usdt_arg() implementations for x86, s390x, arm64, riscv and arm,
but none for LoongArch. parse_usdt_arg() therefore falls through to the
`#else` stub returning -EOPNOTSUPP, causing USDT auto-attach to fail while
BPF program loading succeeds.

The selftest side already defines USDT_ARG_CONSTRAINT "nmr" for
__loongarch__, so .note.stapsdt entries are emitted correctly, with
constants like "-4@400".

Add a __loongarch__ branch that maps ABI register names (after stripping
the leading '$') to offsets of struct user_pt_regs.regs[], which is
layout-compatible with the first 32 entries of the kernel struct pt_regs,
and parses both the register and constant argument formats.

GCC also emits numeric register names (e.g. "r22") for m-constraint
operands, which calc_pt_regs_off() resolves to regs[N]. LoongArch GAS
uses "$reg, offset" as memory operand syntax, so parse it as
USDT_ARG_REG_DEREF (read *(reg + offset)) rather than a register value.

Tested on LoongArch64:
Before:
$ sudo ./test_progs -t usdt
...
Summary: 0/0 PASSED, 0 SKIPPED, 1/4 FAILED
(libbpf: usdt: libbpf doesn't support USDTs on current architecture,
failed to auto-attach: -EOPNOTSUPP)
After:
$ sudo ./test_progs -t usdt
...
Summary: 1/4 PASSED, 0 SKIPPED, 0/0 FAILED
(#667 usdt:OK, all 4 subtests OK: basic, multispec,
urand_auto_attach, urand_pid_attach)

Signed-off-by: Yangyang Lian <lianyangyang@kylinos.cn>

---
--- a/tools/lib/bpf/usdt.c
+++ b/tools/lib/bpf/usdt.c
@@ -1692,6 +1692,100 @@
 	return len;
 }
 
+#elif defined(__loongarch__)
+
+static int calc_pt_regs_off(const char *reg_name)
+{
+	static const struct {
+		const char *name;
+		size_t pt_regs_off;
+	} reg_map[] = {
+		{ "zero", offsetof(struct user_pt_regs, regs[0]) },
+		{ "ra",   offsetof(struct user_pt_regs, regs[1]) },
+		{ "tp",   offsetof(struct user_pt_regs, regs[2]) },
+		{ "sp",   offsetof(struct user_pt_regs, regs[3]) },
+		{ "a0",   offsetof(struct user_pt_regs, regs[4]) },
+		{ "a1",   offsetof(struct user_pt_regs, regs[5]) },
+		{ "a2",   offsetof(struct user_pt_regs, regs[6]) },
+		{ "a3",   offsetof(struct user_pt_regs, regs[7]) },
+		{ "a4",   offsetof(struct user_pt_regs, regs[8]) },
+		{ "a5",   offsetof(struct user_pt_regs, regs[9]) },
+		{ "a6",   offsetof(struct user_pt_regs, regs[10]) },
+		{ "a7",   offsetof(struct user_pt_regs, regs[11]) },
+		{ "t0",   offsetof(struct user_pt_regs, regs[12]) },
+		{ "t1",   offsetof(struct user_pt_regs, regs[13]) },
+		{ "t2",   offsetof(struct user_pt_regs, regs[14]) },
+		{ "t3",   offsetof(struct user_pt_regs, regs[15]) },
+		{ "t4",   offsetof(struct user_pt_regs, regs[16]) },
+		{ "t5",   offsetof(struct user_pt_regs, regs[17]) },
+		{ "t6",   offsetof(struct user_pt_regs, regs[18]) },
+		{ "t7",   offsetof(struct user_pt_regs, regs[19]) },
+		{ "t8",   offsetof(struct user_pt_regs, regs[20]) },
+		{ "fp",   offsetof(struct user_pt_regs, regs[22]) }, /* $fp = $s9 = r22 */
+		{ "s9",   offsetof(struct user_pt_regs, regs[22]) },
+		{ "s0",   offsetof(struct user_pt_regs, regs[23]) },
+		{ "s1",   offsetof(struct user_pt_regs, regs[24]) },
+		{ "s2",   offsetof(struct user_pt_regs, regs[25]) },
+		{ "s3",   offsetof(struct user_pt_regs, regs[26]) },
+		{ "s4",   offsetof(struct user_pt_regs, regs[27]) },
+		{ "s5",   offsetof(struct user_pt_regs, regs[28]) },
+		{ "s6",   offsetof(struct user_pt_regs, regs[29]) },
+		{ "s7",   offsetof(struct user_pt_regs, regs[30]) },
+		{ "s8",   offsetof(struct user_pt_regs, regs[31]) },
+	};
+	const char *name = reg_name;
+	int i, reg_num;
+
+	if (*name == '$')
+		name++;
+	/* GCC also emits numeric register names like "r22" for m-constraint operands. */
+	if (sscanf(name, "r%d", &reg_num) == 1) {
+		if (reg_num >= 0 && reg_num < 32)
+			return offsetof(struct user_pt_regs, regs[reg_num]);
+	}
+	for (i = 0; i < ARRAY_SIZE(reg_map); i++)
+		if (strcmp(name, reg_map[i].name) == 0)
+			return reg_map[i].pt_regs_off;
+
+	pr_warn("usdt: unrecognized register '%s'\n", reg_name);
+	return -ENOENT;
+}
+
+static int parse_usdt_arg(const char *arg_str, int arg_num, struct usdt_arg_spec *arg, int *arg_sz)
+{
+	char reg_name[16];
+	int len, reg_off;
+	long off;
+
+	/* Memory dereference: -4@$a0, 0 / -4@r22, -8 (GAS "$reg, offset" syntax) */
+	if (sscanf(arg_str, " %d @ %15[$a-zA-Z0-9], %ld %n",
+		   arg_sz, reg_name, &off, &len) == 3) {
+		reg_off = calc_pt_regs_off(reg_name);
+		if (reg_off < 0)
+			return reg_off;
+		arg->arg_type = USDT_ARG_REG_DEREF;
+		arg->val_off = off;
+		arg->reg_off = reg_off;
+	/* Constant: -4@400 / -4@256 (no '$' prefix) */
+	} else if (sscanf(arg_str, " %d @ %ld %n", arg_sz, &off, &len) == 2) {
+		arg->arg_type = USDT_ARG_CONST;
+		arg->val_off = off;
+		arg->reg_off = 0;
+	/* Register read: -4@$a0 / -4@r4 */
+	} else if (sscanf(arg_str, " %d @ %15[$a-zA-Z0-9] %n", arg_sz, reg_name, &len) == 2) {
+		reg_off = calc_pt_regs_off(reg_name);
+		if (reg_off < 0)
+			return reg_off;
+		arg->arg_type = USDT_ARG_REG;
+		arg->val_off = 0;
+		arg->reg_off = reg_off;
+	} else {
+		pr_warn("usdt: unrecognized arg #%d spec '%s'\n", arg_num, arg_str);
+		return -EINVAL;
+	}
+	return len;
+}
+
 #else
 
 static int parse_usdt_arg(const char *arg_str, int arg_num, struct usdt_arg_spec *arg, int *arg_sz)
