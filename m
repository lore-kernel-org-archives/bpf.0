Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934659;
	b=lnPkbho8kEAVqD07VzHw6RnGh/KPQRB7ZjRU2xGE5LG8X77jklsbKDRsrn7tovkO+dVp
	 HQv4Qwf48lJ0YrADcDSpY0W0zwgjRRHLRbFxuMCCTMempryAmLAXHSXkhttSM9+suCWn+
	 mIsvbvlbPFqIe8XNBTndma/y7q7kqQ/cN0HU3lKvwTn3wxx4vFPTX739YmxbrdOKVCmv1
	 YqMl2S/Htw/ZRmrLswJH99+PlgC7Kw/CqFsXtuhISG9sjEsNpAy0h12KSBuLRx4IvR/uq
	 8GUa3AAuIz+U7sb4RRZhl9oiW+026TgoYylBUUFkWTVw3gERYlJB9mxu0O/VpmhihAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=j2LIE6H5yORLEMlSs7lbJ+TuTnHjpDhge84SSmdPOUc=;
	b=lwhYoTAnWgqMUNxp+3SxK40AKnFViZnyt1ELKLmHQdB8R1Y16Dx0bgaGgYOnnBREX/tU
	 5jc+6kYjVENCWvUN+AhNNQnAJxMSTjfjPTsIHrPPqbYGe4UT+Yr8L6LBXudSoFo/YGmGa
	 evJ+QEhTZZ/yDPAx/3nASUxBUIe4J6ofh87a6XlYLhbDNs4hikrJZTF+e7sRs3NtwJJMv
	 6nAxlxPsdEC7qJkyLrpPkVZJOjSr/IMHyNjXY17x6xDDLkjiEs9WVFj9XUTxu4IYBGO9S
	 oPrVk0VN51JWtyxOwi47q3NIkObh5AxFazRbwd5WDdWm+12MMazGffn710eUX6MzMYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=OXQG11v3;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A633606A325
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 20:30:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A633606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=OXQG11v3
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6ba1e22ff4dso156154a12.2
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 12:30:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796934657; x=1797539457; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j2LIE6H5yORLEMlSs7lbJ+TuTnHjpDhge84SSmdPOUc=;
        b=OXQG11v3jVON4J2s/mqxlIx/Mn8ne15xlISBXRcCPcCOoujFcK3nrwJw65HFQUVvBu
         NXmu7/bKe0gSoKQsOzFTQPGe3aMXytWc7LoSo+ofxIv8e6K5wYlvq9UQJa22PEmqHCwJ
         7HkuqUpF2YLViV+fo7g1EX+QrbBZqO6N+QgyQ4bX+gYolnuxprcUozkzDc6/1f8K9g59
         rnnllSoNeWCtqammmtphNm8m2aRPXtq66fZyoYV5f0C/XvNeX1h6KxVo4fSaYmQKO1MZ
         b5pAxEHXotLwN8pdEul0yLWiOtoq1/vw1i1BzILUAwCYc67ub+c08yhqgVFKYZho/NpX
         arwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796934657; x=1797539457;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j2LIE6H5yORLEMlSs7lbJ+TuTnHjpDhge84SSmdPOUc=;
        b=RD6xyl6AMtUhsMNDOhLzcyH6Sk80Kinam/G52BfPxO7fLw/DLxAWDM2bi6wwMXOxAW
         roq6wWREVoyQhbLRk2N6Emay3yQattkNRjn9jLoYES5sEehzIU25rmTLLZhM8Zze4cnK
         iIG0Fzvszq+agyu+6bBOqDWldvzjvva/KDJmqEDWF2uyJFhu5vtwwhN6rBBGZyiHTrfm
         Te/mgKnP+I0Wsc1V2aAQd9ep08Vgb74DSX0YAo95Z4WNEabG0MF1SMdpiFlcB6Q1zLuV
         otqsXvNolArDADEz+6rJM04DnPn/AM1Rafy8IReFER/PtUjm/VSJqnQJLoCMizqbrVQ7
         /yQw==
X-Forwarded-Encrypted: i=1; AL+hErHhU7TFO9dV2k4SSHErFoNOSx/AhBgnLqwSAroGOzcp1nFhOgmBkXffzxJV4nN2r2faq6I=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyk+FXvEoryDvar+xyC1kAaMetomWZBLb2RPTzzlJQ+6TVSyXn
	ttBPTHvvFxHTRTUohJSjrj5SLprVfoIJHK5uichdyhW++3GQJdIkuyJCHVctoXR+8DY=
X-Gm-Gg: AZFdTZePyA0iP2IyLWwSKRUiNsXtedScbuXUsIWW75N0dFT5HGYeta2rtGRogyYz34Z
	0i4ydd1Eiw+kSCrizLaE6UKUbtOAyBR5gsVfG/UCdr1aMOwzsKUmOtdYkSoNwTj5t0EBcKNgS2q
	mkP8BO8se8sZb9Wg4z7SlGcWLMpJL4aKStVekWfQ4MgeBKMVQwWlNErYtXLoychsngKWNuo6F4l
	Cn5up5NKi6ZGXr2lUrKLlAirB84HwOwYzo5QdfVTziKrUz8LcWbj5phkBjj0eDiiwzsCwXYWPjT
	6gyb98Bw4x3oGnORXlsPFYv/a7tFvGzKWE4g8XWJgnqfNwdCcq9qhZMh4rivlKXG6msVdgOAVn8
	i2duVCZD0TBaN4E6vpFgFzhlLahWsNioGa8M6skZ5xKZFLJ50smb0gENmYtJuUQkh3QAois6DBo
	hID9r47uMG8Cv1FefLbAK+E8uLx7tnQmjcfPz2C/MP2O8d4t/GkzxvWeF4roTG0ELxKucdDzla1
	Uxr5aJyj9kPQeVM1tDdZ6IYLu4MaoHmJNZWLAI6msmyNe5A+bqpR5F3HjiONZ7HU0zWpRHl6zc8
	KyIq2HYqaow00VrcI8PvHR3tWigZbVNQLMz8yH2jT7TB5Xk=
X-Received: by 2002:a05:6402:c6c2:10b0:6bc:5608:2044 with SMTP id 4fb4d7f45d1cf-6c16af7593fmr225278a12.10.1796934657565;
        Thu, 10 Dec 2026 12:30:57 -0800 (PST)
Received: from L9JK9NPFH9 ([2a09:bac6:37ad:1e5a::306:2])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5591sm155984a12.2.2026.12.10.12.30.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 12:30:56 -0800 (PST)
From: Tianyi Gao <tianyi@cloudflare.com>
To: netdev@vger.kernel.org,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Willem de Bruijn <willemb@google.com>
Cc: "David S. Miller" <davem@davemloft.net>,
	Simon Horman <horms@kernel.org>,
	David Keogh <dkeogh@amazon.com>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	David Woodhouse <dwmw2@infradead.org>,
	Dragos Tatulea <dtatulea@nvidia.com>,
	Nimrod Oren <noren@nvidia.com>,
	Alasdair McWilliam <alasdair@mcwilliam.dev>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Magnus Karlsson <magnus.karlsson@intel.com>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Alexei Starovoitov <ast@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Donald Hunter <donald.hunter@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Shuah Khan <shuah@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Breno Leitao <leitao@debian.org>,
	=?UTF-8?q?Asbj=C3=B8rn=20Sloth=20T=C3=B8nnesen?= <ast@fiberby.net>,
	Danielle Ratson <danieller@nvidia.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	bpf@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	kernel-team@cloudflare.com,
	nh-open-source@amazon.com,
	Stephen Hemminger <stephen@networkplumber.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	"Remy D. Farley" <one-d-wide@protonmail.com>,
	Amery Hung <ameryhung@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Andy Roulin <aroulin@nvidia.com>,
	Anil Kaushik <anilkaushikwireless@gmail.com>,
	Demos Ra <demosthenes.ra@gmail.com>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Joe Damato <joe@dama.to>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Li RongQing <lirongqing@baidu.com>,
	Louis Scalbert <louis.scalbert@6wind.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Martin Karsten <mkarsten@uwaterloo.ca>,
	Matt Bobrowski <mattbobrowski@google.com>,
	Michael Bommarito <michael.bommarito@gmail.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	Song Liu <song@kernel.org>,
	Thorsten Leemhuis <linux@leemhuis.info>,
	Wang Zhan <wang.zhan@smartx.com>,
	Yonghong Song <yonghong.song@linux.dev>,
	Zhou Qiuyue <n0ps1edzz@gmail.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Jeff Layton <jlayton@kernel.org>,
	Tianyi Gao <tianyi.gao@linux.dev>,
	Tianyi Gao <tianyi@cloudflare.com>
Subject: [PATCH net-next v4 08/13] selftests/bpf: Test the tx_extra_headroom decl tag
Date: Thu, 10 Dec 2026 20:30:11 +0000
Message-ID: <fd19faab91f99a5c40d0478578a7d5fbd54ef6b7.1796916434.git.tianyi@cloudflare.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796916434.git.tianyi@cloudflare.com>
References: <cover.1796916434.git.tianyi@cloudflare.com>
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

Check that the verifier accepts a "tx_extra_headroom:" tag of
NETDEV_TX_EXTRA_HEADROOM_MAX (512 bytes), and rejects a tag above it, a
tag with a plus sign and two tags on the same program.

Signed-off-by: Tianyi Gao <tianyi@cloudflare.com>
---
v4:
- Use __tx_extra_headroom().

v2:
- New patch.
---
 .../selftests/bpf/prog_tests/verifier.c       |  2 +
 .../bpf/progs/verifier_tx_extra_headroom.c    | 40 +++++++++++++++++++
 2 files changed, 42 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/progs/verifier_tx_extra_headroom.c

diff --git a/tools/testing/selftests/bpf/prog_tests/verifier.c b/tools/testing/selftests/bpf/prog_tests/verifier.c
index 5a31f04677e0..e11477589608 100644
--- a/tools/testing/selftests/bpf/prog_tests/verifier.c
+++ b/tools/testing/selftests/bpf/prog_tests/verifier.c
@@ -126,6 +126,7 @@
 #include "verifier_subreg.skel.h"
 #include "verifier_tailcall.skel.h"
 #include "verifier_tailcall_jit.skel.h"
+#include "verifier_tx_extra_headroom.skel.h"
 #include "verifier_typedef.skel.h"
 #include "verifier_uninit.skel.h"
 #include "verifier_unpriv.skel.h"
@@ -317,6 +318,7 @@ void test_verifier_subprog_topo(void)        { RUN(verifier_subprog_topo); }
 void test_verifier_subreg(void)               { RUN(verifier_subreg); }
 void test_verifier_tailcall(void)             { RUN(verifier_tailcall); }
 void test_verifier_tailcall_jit(void)         { RUN(verifier_tailcall_jit); }
+void test_verifier_tx_extra_headroom(void)    { RUN(verifier_tx_extra_headroom); }
 void test_verifier_typedef(void)              { RUN(verifier_typedef); }
 void test_verifier_uninit(void)               { RUN(verifier_uninit); }
 void test_verifier_unpriv(void)               { RUN(verifier_unpriv); }
diff --git a/tools/testing/selftests/bpf/progs/verifier_tx_extra_headroom.c b/tools/testing/selftests/bpf/progs/verifier_tx_extra_headroom.c
new file mode 100644
index 000000000000..21432ad6b111
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/verifier_tx_extra_headroom.c
@@ -0,0 +1,40 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#include <linux/bpf.h>
+#include <bpf/bpf_helpers.h>
+#include "bpf_misc.h"
+
+SEC("tc")
+__tx_extra_headroom(512)
+__success
+int tag_max(struct __sk_buff *skb)
+{
+	return 0;
+}
+
+SEC("tc")
+__tx_extra_headroom(513)
+__failure __msg("invalid tx_extra_headroom tag '513'")
+int tag_above_max(struct __sk_buff *skb)
+{
+	return 0;
+}
+
+SEC("tc")
+__tx_extra_headroom(+20)
+__failure __msg("invalid tx_extra_headroom tag '+20'")
+int tag_plus_sign(struct __sk_buff *skb)
+{
+	return 0;
+}
+
+SEC("tc")
+__tx_extra_headroom(20)
+__tx_extra_headroom(30)
+__failure __msg("multiple tx_extra_headroom tags for main subprog")
+int tag_twice(struct __sk_buff *skb)
+{
+	return 0;
+}
+
+char _license[] SEC("license") = "GPL";
-- 
2.56.0

