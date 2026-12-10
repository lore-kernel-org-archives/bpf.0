Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934650;
	b=upLXQbpBSeCGHrn/wnv8fMvsEYnDwM+WIlP/kdU/q4Yi/cYAfDG9BOEra+60ik63TYJ1
	 XOJ9pXgzffiKWnIzdDV6cKihceB0m0gdDUgY+oGg9ln6Ty3z+H6BC4B576og7mnrDv1Rv
	 JQQVHtmVRGiiSXpjIB5QEXu8DXWti3E5QmY8flFC4hll0rUZRLYtBBMCBBq6UDOnANzZV
	 osnHHHLLdEFE+r5uE6swpPAksmZf0WyY+f7fxhzE3D1pRx10BMnMryReccM1/Cz9tNm/4
	 Jt+tEsj/RdPxqzSrW2X86q1WFTqBgTHvdi1Zx6h4i9oyS3MOuqKqFq+Z39N0fEv1NRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bzvmK/GKs4vcz0lNVe5PRfclGAmFOj29S62MpVI9RF8=;
	b=X1MtPnGzshfrqk07+y8m2TNtJ7m4FOWCPNUlmHR93gakhsf+IhV93u+EehRIqigc7o/h
	 C5ZFBxurUCIsULuIOM85MkfzCSBg5qrmgl317VKzPVTqxYY04jkD79k4psdEOJi+qUxa2
	 xCfmT+FSdRIwIQ7zP+YBOWfiOgWaVOBYszgTAVawUkd1/XYWiNS6e2OFs80lmzD0nNa7Z
	 ev0cBEvMUC4SErZGrN8GomYYYr5JwVYCEo+PkmZHUvO8oGl5zq+ke/IdnNoy9KFWYiTLG
	 0nE7O7rEH/hJ3Aad3iXH6Cv/HCmpppUOHi5tTZo3z56Z0JIo/Tm7x8Kdw23dF8mtwPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=KfDDm8Vd;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DDA7606A329
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 20:30:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DDA7606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=KfDDm8Vd
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b8a1f59d5eso130026a12.3
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 12:30:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796934649; x=1797539449; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bzvmK/GKs4vcz0lNVe5PRfclGAmFOj29S62MpVI9RF8=;
        b=KfDDm8VdOS9AKCaJ+P4vxyEy5JUkKnWQY1KJfLbDpQdd6/qAwzSbDtAobtY+KzRCIw
         u2N/KyD1XCps5DCXrxh5ICwd+Sb17677fA6pUI1Ns5JYnoQOgW3nc3MK2Y+9i/TUXooo
         e/EV92wPc02FqehkT5hfH0zZrIByNLxUQaZ9JYqlrStDWImC3MsAVR4n9zV/w1jeiKVr
         ZzTfKXs0aGLDcG4KQTO8wO2vVfc/Hf5sodGzD4cZGx5haof89CCqByACu+VpGnM74nPV
         h52UQzQVfVCEH8eu6R4fMLt5EGMbWAqGiLobj/P+TUUEw5uHQxOdnMPRl/1R3iacM9WD
         RiIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796934649; x=1797539449;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bzvmK/GKs4vcz0lNVe5PRfclGAmFOj29S62MpVI9RF8=;
        b=kscFuuZq1ydNBs5LCO3jh/+NYgvz2/N1545VMuDF/zmgj0m4b7rNxf5Hoi/GBktTcU
         Wvqm+oSleeF0WGvAIM2FEuaB4rcYQPF/kml0GebEM2YHrd11MYDhlSI1HGFfYkGzm0dw
         DEXInanx/7UkgloEnXxrXQSSEHsCsWoVMzgTGYv07vPtfugvb+IBjkBaaQbf8YFKRm38
         3PD0DbXIKkrNXa1C14xf0FDoaVy1PsaypDtxBjRe7kd//AGThgGNUj5eXFIkoYWG0FN/
         XLMMI2+QT4L/VvpNUfl17UrrM9llUrPOyH9lDkDvxpLgc+Ked8nYNPHIXd1oLFje0W6C
         Ui2g==
X-Forwarded-Encrypted: i=1; AL+hErEY4vhDCV9ZpRijh8rdBJlEUZq8dlXcXcx0+6Ohn0EKYqvYcbT4+PpD8G3UqDGMLws9SZU=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2D2DIDFnZfa1iA98A8bfu15uIo7QHJRa/82/ClEa3CKLUNiul
	PNeTDGVCOuE3oHPMj9XZzydYWtZQapUpBKRSAugBEbFk3HihKJO8ZS0N7h2M3KJ4bg8=
X-Gm-Gg: AZFdTZdAT5k/hvFm8SVOtZjI2iQdWqIAXRc2xFLVW+v9DUuxy7QQSNiETMF9JGw8iap
	xSH+Ri59195hXtf73jCccS87M2BD3j6mSLLM8GedGCey2PCa5xOaktSu1fdeK8HQYMa8Yv4frud
	BXZMHoHn91RLczx/Zjyx004fapYUqVfbmG+berZjMrMfGV3zWzq7tuHwN/XAydsUTjuTRbROurw
	Fn1RwaKsjDt6KHTTDOI3+N5JLlfuxvG5dVdVNnexNUGhON/UqQ4G15FPEfVJ8EX8ThqK5q2q2dj
	2imGV14hswgzFEHYVjzSTrKa/qOrbMJTs6J510bl6ro79L9Lb2cdEofgjDlQWeYfatnUKlOVhIG
	DTRIZEvC62T8p3LUb07rUDW5++oyY+DPuewxZhYaqKSi+slZKNbdbisiAdW5MgsINq43rUNlpS9
	lDpk4pyR/aRmNH9aPl15n84LQS7fXihjRb+/v+AHFUQDQKBpOV+s9Jwn7XZuVdhEMUrf2R2mTOP
	lEFxKW334W8Dqav2qvOCTlbdJs8XgIsIRefxX54sJY0jDuU7bD3xTLZrqI85OiyOaEAuTQacXXQ
	uBxhFVyBpoCyzPFGzK80dwcr90TB9DNSsRSELwPqSa+sWdg=
X-Received: by 2002:a05:6402:2807:b0:6ba:d1e3:17a9 with SMTP id 4fb4d7f45d1cf-6c16be0c614mr308066a12.22.1796934648675;
        Thu, 10 Dec 2026 12:30:48 -0800 (PST)
Received: from L9JK9NPFH9 ([2a09:bac6:37ad:1e5a::306:2])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5591sm155984a12.2.2026.12.10.12.30.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 12:30:47 -0800 (PST)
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
Subject: [PATCH net-next v4 06/13] bpf, tcx: Set tx_extra_headroom from a decl tag on egress programs
Date: Thu, 10 Dec 2026 20:30:09 +0000
Message-ID: <9caa82147903cad8fc443d620bd8810675fabc6a.1796916434.git.tianyi@cloudflare.com>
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

A program at TC egress can push headers, for example to encapsulate a
packet. A locally generated UDP, raw or AF_PACKET packet gets only
LL_RESERVED_SPACE() of headroom, so bpf_skb_adjust_room() reallocates
every such packet.

The kernel cannot know how many bytes a program pushes, so the program
declares it with a BTF decl tag on its main function:

	SEC("tcx/egress")
	__attribute__((btf_decl_tag("tx_extra_headroom:64")))
	int prog(struct __sk_buff *skb)

The verifier parses the tag at load, as it does for
"exception_callback:". It rejects a tag that does not parse or is above
NETDEV_TX_EXTRA_HEADROOM_MAX (512 bytes). The verifier stores the value
in struct bpf_prog_aux, in a hole after freplace_link_cnt, so the struct
does not grow.

The egress programs of a device run one after another, so their pushes
add up. On each attach, detach or replace, tcx adds up the tags under
RTNL and rounds the sum up to 4 bytes. tx_extra_headroom also holds
other values, such as the veth attribute of a later patch. So tcx limits
the sum to NETDEV_TX_EXTRA_HEADROOM_MAX minus those values.

tcx keeps the result in struct tcx_entry, in a hole after miniq_active,
so the struct does not grow. It replaces the old result in
tx_extra_headroom with the new one, instead of recalculating
tx_extra_headroom.

Tags on ingress programs, tail call targets and freplace programs are
ignored, like "exception_callback:" on subprogs. An ingress program does
not see transmitted packets. The other two are never attached at tcx,
and the tag of the attached program covers the whole chain.

Only tcx is supported. A cls_bpf filter is attached to a tc block, which
can be shared by several devices.

Suggested-by: Dragos Tatulea <dtatulea@nvidia.com>
Signed-off-by: Tianyi Gao <tianyi@cloudflare.com>
---
v4:
- Add the tags to tx_extra_headroom and subtract the value added before,
  instead of recalculating tx_extra_headroom (Willem).
- Document that AF_XDP and AF_PACKET with PACKET_QDISC_BYPASS skip
  TC egress.

v3:
- Document the -EEXIST failure for two tags (Sashiko).
- Name the packets that get only LL_RESERVED_SPACE() of headroom
  (Sashiko).

v2:
- New patch, replaces IFLA_TX_EXTRA_HEADROOM for the TC egress case
  (Dragos, Willem, Stephen).
---
 Documentation/networking/netdevices.rst | 26 +++++++++++++++++++
 include/linux/bpf.h                     |  1 +
 include/net/tcx.h                       |  1 +
 kernel/bpf/tcx.c                        | 27 ++++++++++++++++++++
 kernel/bpf/verifier.c                   | 34 +++++++++++++++++++++++++
 5 files changed, 89 insertions(+)

diff --git a/Documentation/networking/netdevices.rst b/Documentation/networking/netdevices.rst
index ce4212812822..c44e380b7e1b 100644
--- a/Documentation/networking/netdevices.rst
+++ b/Documentation/networking/netdevices.rst
@@ -469,6 +469,32 @@ allocation uses the new value. Together with ``tx_extra_headroom``, this
 part is at most 512 bytes. Native XDP on veth still copies locally
 generated packets, because their head is not a page fragment.
 
+The kernel sets ``tx_extra_headroom`` of a device to the sum of these
+values, each rounded up to a multiple of 4 bytes:
+
+* the headroom that each program at tcx egress of the device declares,
+  added up
+
+The headroom of the tcx programs is limited so that the sum stays at
+most 512 bytes.
+
+AF_XDP and AF_PACKET with ``PACKET_QDISC_BYPASS`` skip TC egress, so their
+packets do not use the headroom of the tcx programs.
+
+A program at tcx egress declares its headroom with a BTF decl tag on its
+main function. The value is a decimal number of bytes:
+
+.. code-block:: c
+
+  SEC("tcx/egress")
+  __attribute__((btf_decl_tag("tx_extra_headroom:64")))
+  int prog(struct __sk_buff *skb)
+
+The tag of the attached program covers the whole tail call chain. Tags on
+tail call targets, freplace programs and programs at tcx ingress are
+ignored. Loading a program whose tag is above 512 or does not parse fails
+with ``-EINVAL``. Loading a program with two tags fails with ``-EEXIST``.
+
 NETDEV_INTERNAL symbol namespace
 ================================
 
diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index a6976776e90b..eeb2f1a76ae6 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -1965,6 +1965,7 @@ struct bpf_prog_aux {
 	u64 (*bpf_exception_cb)(u64 cookie, u64 sp, u64 bp, u64, u64);
 	u16 stack_arg_sp_adjust;
 	u16 freplace_link_cnt; /* counts freplace links extending this prog */
+	u16 tx_extra_headroom; /* from the "tx_extra_headroom:" decl tag */
 #ifdef CONFIG_SECURITY
 	void *security;
 #endif
diff --git a/include/net/tcx.h b/include/net/tcx.h
index 23a61af13547..192ebcb474e4 100644
--- a/include/net/tcx.h
+++ b/include/net/tcx.h
@@ -14,6 +14,7 @@ struct tcx_entry {
 	struct mini_Qdisc __rcu *miniq;
 	struct bpf_mprog_bundle bundle;
 	u32 miniq_active;
+	u8 tx_extra_headroom;
 	struct rcu_head rcu;
 };
 
diff --git a/kernel/bpf/tcx.c b/kernel/bpf/tcx.c
index 02db0113b8e7..750dc4a00b24 100644
--- a/kernel/bpf/tcx.c
+++ b/kernel/bpf/tcx.c
@@ -7,6 +7,28 @@
 
 #include <net/tcx.h>
 
+static void tcx_set_tx_extra_headroom(struct net_device *dev,
+				      struct bpf_mprog_entry *entry,
+				      struct bpf_mprog_entry *entry_new,
+				      bool ingress)
+{
+	struct tcx_entry *tcx = tcx_entry(entry);
+	unsigned int base = dev->tx_extra_headroom - tcx->tx_extra_headroom;
+	unsigned int headroom = 0;
+	struct bpf_mprog_fp *fp;
+	struct bpf_prog *prog;
+
+	if (ingress)
+		return;
+	if (entry_new)
+		bpf_mprog_foreach_prog(entry_new, fp, prog)
+			headroom += prog->aux->tx_extra_headroom;
+	headroom = min(DIV_ROUND_UP(headroom, 4),
+		       NETDEV_TX_EXTRA_HEADROOM_MAX / 4 - base);
+	tcx->tx_extra_headroom = headroom;
+	WRITE_ONCE(dev->tx_extra_headroom, base + headroom);
+}
+
 int tcx_prog_attach(const union bpf_attr *attr, struct bpf_prog *prog)
 {
 	bool created, ingress = attr->attach_type == BPF_TCX_INGRESS;
@@ -46,6 +68,7 @@ int tcx_prog_attach(const union bpf_attr *attr, struct bpf_prog *prog)
 			tcx_skeys_inc(ingress);
 		}
 		bpf_mprog_commit(entry);
+		tcx_set_tx_extra_headroom(dev, entry, entry_new, ingress);
 	} else if (created) {
 		tcx_entry_free(entry);
 	}
@@ -84,6 +107,7 @@ int tcx_prog_detach(const union bpf_attr *attr, struct bpf_prog *prog)
 		tcx_entry_sync();
 		tcx_skeys_dec(ingress);
 		bpf_mprog_commit(entry);
+		tcx_set_tx_extra_headroom(dev, entry, entry_new, ingress);
 		if (!entry_new)
 			tcx_entry_free(entry);
 	}
@@ -160,6 +184,7 @@ static int tcx_link_prog_attach(struct bpf_link *link, u32 flags, u32 id_or_fd,
 			tcx_skeys_inc(ingress);
 		}
 		bpf_mprog_commit(entry);
+		tcx_set_tx_extra_headroom(dev, entry, entry_new, ingress);
 	} else if (created) {
 		tcx_entry_free(entry);
 	}
@@ -191,6 +216,7 @@ static void tcx_link_release(struct bpf_link *link)
 		tcx_entry_sync();
 		tcx_skeys_dec(ingress);
 		bpf_mprog_commit(entry);
+		tcx_set_tx_extra_headroom(dev, entry, entry_new, ingress);
 		if (!entry_new)
 			tcx_entry_free(entry);
 		tcx->dev = NULL;
@@ -237,6 +263,7 @@ static int tcx_link_update(struct bpf_link *link, struct bpf_prog *nprog,
 		oprog = xchg(&link->prog, nprog);
 		bpf_prog_put(oprog);
 		bpf_mprog_commit(entry);
+		tcx_set_tx_extra_headroom(dev, entry, entry_new, ingress);
 	}
 out:
 	rtnl_unlock();
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 85fec1f38927..44cf8cf1fd28 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -2684,6 +2684,36 @@ static int add_subprog(struct bpf_verifier_env *env, int off)
 	return i;
 }
 
+static int bpf_find_tx_extra_headroom(struct bpf_verifier_env *env)
+{
+	struct bpf_prog_aux *aux = env->prog->aux;
+	const struct btf_type *t;
+	const char *value;
+	u16 headroom;
+	int ret;
+
+	if (!aux->func_info_cnt)
+		return 0;
+	t = btf_type_by_id(aux->btf, aux->func_info[0].type_id);
+	value = btf_find_decl_tag_value(aux->btf, t, -1, "tx_extra_headroom:");
+	if (IS_ERR(value)) {
+		ret = PTR_ERR(value);
+		if (ret == -ENOENT)
+			ret = 0;
+		else if (ret == -EEXIST)
+			verbose(env,
+				"multiple tx_extra_headroom tags for main subprog\n");
+		return ret;
+	}
+	if (!isdigit(*value) || kstrtou16(value, 10, &headroom) ||
+	    headroom > NETDEV_TX_EXTRA_HEADROOM_MAX) {
+		verbose(env, "invalid tx_extra_headroom tag '%s'\n", value);
+		return -EINVAL;
+	}
+	aux->tx_extra_headroom = headroom;
+	return 0;
+}
+
 static int bpf_find_exception_callback_insn_off(struct bpf_verifier_env *env)
 {
 	struct bpf_prog_aux *aux = env->prog->aux;
@@ -3265,6 +3295,10 @@ static int add_subprogs(struct bpf_verifier_env *env)
 		}
 	}
 
+	ret = bpf_find_tx_extra_headroom(env);
+	if (ret < 0)
+		return ret;
+
 	ret = bpf_find_exception_callback_insn_off(env);
 	if (ret < 0)
 		return ret;
-- 
2.56.0

