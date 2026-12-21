Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797896224;
	b=l7RA2u+w4ir/2VCMJE6GcdSPsh/cLzsU0ZHWqqmko65xccTuzGETlBrjthWgldmlY4m4
	 0PNmP7BmOMdJaJijUlsU8c/k/cAdHg6vb16yB7XECyzmTFL/uPY35MZIsK1zg138zusL9
	 xSVnsYlqFZVZez4fzGiuFHSVq37lXzjjsBOBU/waxBfUlaU85zyDYKQGKpzeGoWZZAZOM
	 gdyqUrl/cgepk6ZE86I2Ml7z1ZCSSlXVPk8N7J8SAD+CCKBGH5U32k3YvcRma+HUnSsyR
	 7QJqN1L+hrY8t/Nb4ahuf821wN965cxbDGM06FxeR0gG7jmDVsu0dannFzyW95gpK1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797896224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=jvmxLwzSS/aGLqZEvPdbogtP76LWlxWyJUstVmgLspw=;
	b=ZzcMgzaAwhw1FCoVkOTjmQB5rFYd4ceLCihH/UWzvE+mdbItm2zFBN/qKUdRtpV4xCfW
	 j/FHORtHdu2ixD6wP7Vha6xqTL2DAG/ht6pwei5+0UVGaZVJmI/BIoWsgyJ//FQZx/76a
	 Izf61Jo9NXgo4PJ1kdMcXIiMsJ/I0xMD7MU+/bjSbDEv+5htKGo6lvbFYH5FsB5xSMI13
	 nwgnjNmpZlI3RCErhGXKcuArjkzueHbepDT79YJOQ7Jf4Az6jLLRalg0q06UxlOz7DDNy
	 L7PdewMwSpy6Bzuu+VhSI78kb/L+VLmlosnXc2g4OTpsxMLWvXKSbiUE9CBHclUNImA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cMnp2QnD;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66462606A31A
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 23:37:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66462606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cMnp2QnD
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8f237ff31d0so120644b3a.3
        for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 15:37:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797896224; x=1798501024; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jvmxLwzSS/aGLqZEvPdbogtP76LWlxWyJUstVmgLspw=;
        b=cMnp2QnD7Dc6S/C0ElIsarXiNZFHa6m6GfdbtgxQtG9UiALNLYuyyrnL7sqW0F65NS
         IK3mHWEmf7uqBllcD3ZoUz8Fx1wBQz4EvN10JUTrAHGHUKXXOaBHni6oZqSaVRQ/Px9e
         BudeKmzqiOsvGHh9lyL40GuIO3KrRdLdZKL0SbcxbZBQS9ZST8mgnTxO16a1CcBgqPi+
         KzugMzqRYcaxd2+bqI9yQal4rxIGauS0/KAoxKbo1Xh6pNAHPzot48FjGiU4lRZaiFog
         OcxKxO0AO/cH3TvbQOHIZbUw0FQbS/75UaWnGrKGUuzQ41DJKJ648t/w5Zq9Qbov8ZoE
         tDuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797896224; x=1798501024;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jvmxLwzSS/aGLqZEvPdbogtP76LWlxWyJUstVmgLspw=;
        b=aV00l8VBCVH1xeXsoJ0id666bHaNCLbc3B3yNCe4ElnGuPPrXFtBvJHmVQtGuNdOTV
         Mi9rkr3QfvqWEdybnvQOotdgiWIGe+oJpSMW4qKundgJFeVmLu804BVpW720iWuZyWJQ
         PaOK3O6/KqyVmSyxBe0ctdKM0xDbze+hp7iC/XuCBsxpgVcnU9BdDSMMIbKcM8yisqND
         Mog2I0PktG7Zz0yMPDNWzbcAswNYeh3x9b3DDA+W0cKXftCM4TWRavUDUsK+UESg4nvO
         1K+R3gWAij0ZaWaghQYI8Zl84g/f2bH+zDDTeLf5ZXcuc6M6Yc/mR5q5L9OCk6uFSjbt
         6Srg==
X-Gm-Message-State: AB4q+uHVYMv58cift3+VOgZDQ+oLhZvALhVk89MXNjr25sZH/30cZgKV
	KNTbK0Kr4rgBKgjMOQLXNmRaiwSvokUq/iISEnYPCWnR5Tbb8TgbZeaIjIuL1qkq
X-Gm-Gg: AZFdTZcSOwx4V3QqZOf5fPufxI4a2I0SeSWysxa9RZRRnXxDCoPjGUqY2zAmX+G65ne
	4QbJWWj9TRQf+A/i0m2uSsojOpvpVvpDvX59ZrgLQMCMQAA4S+Tc4NAyCKVLG85eA1670FN7yov
	WQweHgddxYMqbQtPoWggDQIzTtz2APJcGLZuPVGlj1ItladZIKB/nUKjcso5ffJV2jnb4c0UaLh
	xjs7EfkGWo66LGBvyfJFVeYmnFJlQA7M7944FNXDQwC6DhApnMxm7PnTZpF+bo4oFxZ2rRMPgH1
	H5tkLNOQVeOyZNtL01FPpNWoAYn3GxhFUlrAhKxlqLOZvl2g0ZZHLZzQcBgNLJb1KZQiy2bYxJi
	DLw2SRg1zWNg1Dw1OaV2z23XM3xd7DqcIpZQtRleQnHUz/Fd4MIoHrpTVfaqElE0kNN8Ad/StsZ
	IKF00y7PmXiGb8YHdWctMsh2FZwhsvz/dnpncD5bTDSEW/Dzgy+K2cd6be6/OPZNRIVTV33x0Ca
	0WQ7R00AThX3Ip6rZ8+W1nrC6kIEhjLfnOOKp7yWb2LdYStMUEGwdmhWfdsMmRIqF3XYWKZhmtG
	1+m2YJRJ1wv7mZ5bKvMbH+5VQb7JkMm9XRN+NQyVcGXGpWsSanGX5m0lwjxb7G3ReFscjESvFqQ
	E59R4TXzYdXjJgXtv2Js+7XBMMbpgg+fW+8Py2nIdwVlrv1Sj0hcYYbEqwg==
X-Received: by 2002:a17:90b:4a45:b0:3bb:ac88:1af with SMTP id 98e67ed59e1d1-3bbbb48a76bmr284582a91.21.1797896223623;
        Mon, 21 Dec 2026 15:37:03 -0800 (PST)
Received: from swarn-linux.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6afb8aesm14515557a91.3.2026.12.21.15.37.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:37:03 -0800 (PST)
From: Swarn Priya <priya13swarn@gmail.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	yonghong.song@linux.dev
Subject: Five more verifier false positives: patches would change how the verifier works
Date: Mon, 21 Dec 2026 15:36:50 -0800
Message-ID: <20261221233650.4151522-1-priya13swarn@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Hi,

We sent patches for safe programs that the verifier rejects ("bpf: Ranges
from callbacks, ctx fields, rodata and the stack",
https://lore.kernel.org/bpf/20261221231643.4148390-1-priya13swarn@gmail.com/,
and "bpf: Keep the difference of two numbers that a jump compares",
https://lore.kernel.org/bpf/20261221232806.4149866-1-priya13swarn@gmail.com/).

We found five more kinds of such programs, on bpf-next (6eb627effe3d) and
on Linux 7.0. We can send patches for them too, but unlike the ones
above, each would change how the verifier works, not only add a range it
already knows. So we would like to ask first whether you want them, and
in what form, before we build the patches.

In each example, table is u8 table[64], and the index is below 64 on
every input.

1. Global functions

A global function is verified once, for any argument, and its caller
gets an unknown result. A bound the caller puts on the argument, or the
function puts on its result, is lost:

  __noinline int verdict(u32 i) { return table[i] ? 1 : 2; }
  ... return verdict(x & 63);               /* rejected in verdict() */

  __noinline u32 pick(u32 x) { return x & 63; }
  ... return table[pick(x)] ? 1 : 2;        /* rejected */

The patch would give the caller a summary of the function's result
range, computed when the function is verified.

2. A value loaded twice

The verifier does not remember what a load returned, so a value that is
checked and then loaded again is unbounded:

  if (data + 16 > end || *(volatile u8 *)(data + 15) >= 64)
          return XDP_PASS;
  return table[*(volatile u8 *)(data + 15)] ? 1 : 2;   /* rejected */

The patch would remember the value of a load until the memory may change.
If you consider this by design, we will leave it.

3. Bit counts

clang computes __builtin_popcount() with shifts, masks and a multiply
that adds the four byte counts. The verifier gives the result 0..127,
not 0..32, so table[__builtin_popcount(x)] is rejected; clz has the same
form. The patch would need a rule for this pattern, or clang could emit
it differently for BPF. Which would you prefer?

4. Signed division and remainder by a constant

clang computes s % 64 for a signed s as s - ((s + b) & -64), with b = 63
if s < 0 and 0 otherwise. The verifier does not know that both terms
come from the same s, and gives the result only "below 2^31":

  int r = (int)x % 64;                      /* -63 <= r <= 63 */
  if (r >= 0)
          return table[r] ? 1 : 2;          /* rejected */

The patch would add an equation for "x & -2^k" (x minus a value in
[0, 2^k - 1]) to the equations bpf-next keeps between registers.

5. Relations the second patch above does not keep

  if (x != y || y >= 64) return;  table[x];          /* x == y */
  if ((x | y) >= 64) return;      table[x];          /* x <= (x | y) */
  if (y > x || x >= 64) return;   table[x - y];      /* 32-bit compares */

and checks on the packet length that do not reach the packet pointer:

  if (end - data < x + 4) return;  *(u32 *)(data + x);

The patch would keep more kinds of relations between registers.

We have the C programs, a variant of each that loads, and the verifier
logs, and can send them. Please let us know which of these you would
like patches for.

Thanks,
Swarn Priya
