Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797895019;
	b=ZOLpER1Gl8LtuGWX6SAJ2VY/NQe2KC+1sOkLuA8sBDw4cH+2q2BTFanDeQm/hz0emY2p
	 OVvP80tL0Ewj3gQ6htFsCg8YRumjkdidaEEMN7Ky2/7iXZvLVrXBfoz/93Lg9FEb0QpVD
	 cTT8eZNiI0ApS4zJlsBGSoDMVV7AySfV6A2lfO5+1iH1U4oU4I4XWYFfzkP393XmJQKvU
	 4iSNtW6vmMAQPoWjcJDY5POJm7FkOw87j2jGyct9Ppqt81HX5JvvuO6uiAmm3GR0iKMX9
	 dweyE7UnXZxI2pdIknWQ9ZllhSDmusIZdb7lsWEU0q+R5Ei9vpeGmS/4B0dxWmj9fBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mF7LEmK8cbHbqrhFWh60GNl32xsBSrjQMXzRqnReRo8=;
	b=WYaeLlKWHmvSov7Igy2aFmQ+twwDaR6iDBLqPl2uViqaq2oUzrQidHp9JH2CThHqtpne
	 iDe+N4ooIVVFBk8uzFv+Ah3Rsy7B0VLjIDJVMlBF2RfJatYoDbGcL9BxqpD/ebVr2Oyhz
	 zC2uDYHsB4WoTcxFnT/8kIbmhHnVyNvcD61R2OboWVDwn28gYsXuH3PBHXZU2fqxats0L
	 YsshU0m3FDANYb/9tFUakcvETDuAcbaOz0Cx4TgJgbqE/goKTeeUItHPrPt9BS2fGnj2a
	 ULI4rYin7OvQAoQKrwIlubuP1JprJHHQYHNygZ9XYC5GwxYQVlGwGenjEm24sRxonzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=duxvoq4M;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EBFF606A33B
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 23:16:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EBFF606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=duxvoq4M
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce420ef6a49so359996a12.0
        for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 15:16:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797895018; x=1798499818; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mF7LEmK8cbHbqrhFWh60GNl32xsBSrjQMXzRqnReRo8=;
        b=duxvoq4Mlz1vBoy6yDbZEgsQ3LsYoxIICPtBevLwh4LSZQFlwV3U4m7buBs0s8NSzE
         MIOeiWPvRiR2L1bFfPAgaCGI++N8ZX1jDMZ4iR8hCTV4v49/oGQ4ZDrj/vy0x5EIQw94
         kP00m1U966wUquDgAZSPPFElXg9QFL/YfMAfPWM4TOmt3rOcawp7zRkr0MA/Qh9Vo+4k
         Pi9V1jPmbR0Lh8sX2cjzelSJK45sNO2PwJns9tl0cmXd+EZz8kG2fG5Eh9gjPvsSCzge
         CUrodVA92EiPwaIojJNOZE/Pwww4ka6FUDee+y0FU0xJoqFPL94/oWXbRmmgHF6uv/Fw
         CN+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797895018; x=1798499818;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mF7LEmK8cbHbqrhFWh60GNl32xsBSrjQMXzRqnReRo8=;
        b=ljwb83cCcmh4cNWto9OvylHIrLItnzNrfIxfTjnD2yntDbxed/mryuRXK6YtJhoHWu
         IyEyQU4BWfR/wouFsNM9lbGo8sN5neDTXA1fovIFw2q4kIAk7G4iWfJzypJttMmGY9kj
         QfMgVBKVs/UBLtUaUY14chKIfioXkagKPf8PclyGvFsAmb2YHsl6caWnpFpCNJNwX3uR
         JYW0OHmel4lxHWQB1VTpRl/SmYVELkJF1IUs2bdyhQ9vC7u1Yd1AAHYNB4RzINsGRKxT
         TrhL3uy8xdiF/Uz4i+r8/nyRh2RX+kBhmYF84DFefnCdftjShTKydNgbDJY5j8E3Odyi
         ZZnA==
X-Gm-Message-State: AB4q+uEikwzLjS8z2CvvqqNETI0bw/WMYqSJGoUGOnxnarDc5KQNbI/f
	pYmpMerauu9JHSkUzmItOCocOk3CnqKOVrcJ04DGZtQCIRk88UAJv+OCR6Eum98R
X-Gm-Gg: AZFdTZfw4hOA38ZQBSQ6kxOOYeiT2pdPXtfCjALho4dD9RTAolKI4CGu24deAdUbsU7
	Hs694ahdEMhsBhvsxDGBQ6gNbaigs632REyu+L2MZVO/wg8gBVxe3c/MUljH3Tkc4lKeGhaXofM
	KQU44zM5HTLCDJuhI+pLrJ5QJAv4u65EFpQ2W7g3I6Pu7dfBII8hN/jfa4jIeK40JfXYWWicwEU
	SZH9mfbH/BB8+YCSv9VNpzsr8UNMxFmUfPbu9O+HPV97v/+wHCtGYmM77gUVJaQnVcoYSKwJPKC
	Y3sLNGaHppTElhe/l6BM2J0npQ1RtJNLFr4rienSVdoxB/qlH/NRosp0v4bp04OrTsQVdIZEZ2R
	GAqBq3lEASDmIQusMaLled4awY10ekRBgBNWfMGAxAg4XRUemLyjlQKvVuABataCMaVy4q51amJ
	Ms/Qd6yxnTXKF+6anO5bOUDE31ZuEU6Or/cK1wuUi+L/tG6aT1pDq37jB+aydR9ntDyGfmOQGLh
	IG1JuPrBLd2CJDxZhP/nfoO/IoJ9FsExIciOETLjD7s1TKY0sovofcvgPT2OaCbz+exufPwUbY2
	IQ/cXzK7TpaLxhDkLM9aZnoodWteHhU6JoTFB4xNFwb04Ix1g5IjZW6wYBg5+zESX/+UDNR/6DD
	ZQ0C3aTEqhgrs/piVxBcxXAPFNDBl6scZjtFko6gRkfHZGL+jW2VJE3Xf1A==
X-Received: by 2002:a05:6a20:488:b0:42d:6bba:ed3f with SMTP id adf61e73a8af0-4306ce7b367mr969093637.47.1797895018437;
        Mon, 21 Dec 2026 15:16:58 -0800 (PST)
Received: from swarn-linux.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fc77sm6872530a12.24.2026.12.21.15.16.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:16:58 -0800 (PST)
From: Swarn Priya <priya13swarn@gmail.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	netdev@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	Swarn Priya <priya13swarn@gmail.com>
Subject: [PATCH bpf-next 1/6] bpf: Bound the index that bpf_loop() passes to its callback
Date: Mon, 21 Dec 2026 15:16:38 -0800
Message-ID: <20261221231643.4148390-2-priya13swarn@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221231643.4148390-1-priya13swarn@gmail.com>
References: <20261221231643.4148390-1-priya13swarn@gmail.com>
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

bpf_loop(nr_loops, cb, ctx, 0) calls cb with index 0 .. nr_loops - 1, and
not at all when nr_loops > BPF_MAX_LOOPS. The verifier gives the index an
unknown value, so a callback that uses it to index an array is rejected:

  u8 table[64];
  static int cb(u64 i, u64 *sum)
  {
          *sum += table[i];                 r1 += r2 /* r1 = &table */
          return 0;                         w1 = *(u8 *)(r1 + 0)
  }
  ...
  bpf_loop(64, cb, &sum, 0);

The read of table[i] is rejected: i is unbounded.

Give the index the range [0, min(umax32(nr_loops), BPF_MAX_LOOPS) - 1].
The bound holds for every call, so it holds for the state the callback is
verified with, however the calls are joined.

Signed-off-by: Swarn Priya <priya13swarn@gmail.com>
---
 kernel/bpf/verifier.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 03817f2f7ab..9dac2c117d0 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -12968,11 +12968,23 @@ static int set_loop_callback_state(struct bpf_verifier_env *env,
 				   struct bpf_func_state *callee,
 				   int insn_idx)
 {
+	struct bpf_reg_state *index = &callee->regs[BPF_REG_1];
+	u32 max_loops;
+
 	/* bpf_loop(u32 nr_loops, void *callback_fn, void *callback_ctx,
 	 *	    u64 flags);
 	 * callback_fn(u64 index, void *callback_ctx);
+	 *
+	 * bpf_loop() passes index 0 .. nr_loops - 1, and makes no call
+	 * when nr_loops > BPF_MAX_LOOPS.
 	 */
-	callee->regs[BPF_REG_1].type = SCALAR_VALUE;
+	max_loops = min_t(u32, reg_u32_max(&caller->regs[BPF_REG_1]), BPF_MAX_LOOPS);
+	bpf_mark_reg_unknown(index);
+	if (max_loops) {
+		reg_set_urange64(index, 0, max_loops - 1);
+		reg_set_urange32(index, 0, max_loops - 1);
+		reg_bounds_sync(index);
+	}
 	callee->regs[BPF_REG_2] = caller->regs[BPF_REG_3];
 
 	callee->in_callback_fn = true;
-- 
2.53.0

