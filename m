Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934657;
	b=43ZmwsoEnIfRKFfSblJ4Eg5C5aa2axMQS7b9nlH+ZT4MEYBmtZyUG89lHp36OplKnps9
	 MxUDOaJRUj8mhR3DlPxIhVGJP9Q1nIbRN1aske/KA/5M7g9+kURqcA39YbTEp44G5pXtF
	 S9Ah4F6jmqjjsb7ebf2+/Ogg5cmXEAbRI20yE7nlMrIMUqQqPTzEFUbsZPq7OKKvf6JxD
	 Rle2mGFAw6Q308PwN3s8zf/u9OzUoeA2+32v1yXOcwXpmpDbZbIx8mUvk/Iu5HCwGM3LM
	 4q+JYfvHDF+lFinm+phRIQnnbus+7A3cB8aRJpPf6BdWR81Ufld0sGeepP0BbfqC3Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qTu4Agk0N8qTMjRBpfcvzy1QK1e3gh6nVPMSJPllZo8=;
	b=OksmyegnFPvxgdW33xyUimUAVJFNhB1ibP8e7EfDXQhy5WHWfafUPIS3PgUvLsXpAa/s
	 215jbFDM8jJwTw1qD2PEidmBSri+R4U/s2TzVpqRmRAb4bMkcCBT4GR/aM10sLByFTl4V
	 q4g78X2jA9P0+O6k9hVMB38igmcqE8BZCNpXvMh0/VUvW/qAZWFRzHfOfC0oU3axykoQU
	 JcQSbV9jLOMp/kwW8ppLFuOv9Wo5pmd8hMPs/RxQCxbvtug7lHh1GMT6X/zjzuWWJY/7M
	 KmxqsrcWRVWrBv5JBzp6BX8g8V0Q+xzaiIW0WqphamNz99GZNKsMfyhb3nr7IfWg/uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=W8ck8nuY;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B71C606A329
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 20:30:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B71C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=W8ck8nuY
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so158637a12.3
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 12:30:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796934654; x=1797539454; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qTu4Agk0N8qTMjRBpfcvzy1QK1e3gh6nVPMSJPllZo8=;
        b=W8ck8nuYljAla94vvbQzOXYJtSC8LXBC8OiWvN+nkPrB8okYl+KOODQxIZxhdrsGIV
         L7GdfNUMRLoQLaSf8owb0dT5Q4P/c9BuhSpLaYORfLODrLdzYdXoTK6how0qr434VcaK
         7MEYf4LRGH+T4wyygQxzYJxY8c730fPJVd43pJGVnEz2+wEfpU2XyW5UFqPCUO1sD4ql
         J16c7vUw0ZQrTT7UhMkeZR268XqT+xYGAaR7XG8NonPZCCdT/deDgI7HoCtyusrlsF7W
         YxSwWHihzcQbBqd3rOA0c5DaTsg++qyTBBUZB/TCWuuenVu9Hnn0FwVftYqUdRySLGUh
         rfOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796934654; x=1797539454;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qTu4Agk0N8qTMjRBpfcvzy1QK1e3gh6nVPMSJPllZo8=;
        b=uljxeFro2NM+ITZha5AGJXFPycgSsZoApGcVIlxujLHkptwzTkXx6tNZL3kZqB9DLY
         UI/BAD1KhjWBNuBcjNXkEPtA5Dcc34ousXiORa0OrJzGNUo1GrZJNdizYLFfCccQabXC
         L0gEUK4wmH8CcWzQfcIM/5W5NMSbnhfYy7H1Wmm+JnLNX6VR44Lv1q0249NbuBhbWjEd
         ggBb9dGU1DBx+ZCwcQfgeXrcKivhGLQaL3K82WIAY2+BiEuKatNjhb64yAZuwIdGz6A9
         VY5j86QzOBZL9q6NjBbhZAQkHhiR8uF6yrQeFQGFMBKj6DySN2octoDtdy6ozgRpQtP4
         jR5A==
X-Forwarded-Encrypted: i=1; AL+hErEDoPEDEZaQ13f0N2yw1hJt9sbc1yaSsMlBZmtuC9IewDzfvniYiO2JiWzy0aO/rG+QZSA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFD9dH7KEkUNSGfRuTD1kHmzSQ9p7bNrZsdiufXb6amz7hNYYjr
	eCJbCC35H+H5fmWPZeCP/D5rIlOiCdR1MZkU2YvVUb6uqsREMx8i9zJ2SX4wADg3HmU=
X-Gm-Gg: AZFdTZe+6MXxIZ8/iKCIgDoEBzLzpjN/0h4+P4UbsCRs90wd245XAQVy1OrSJcwEOV5
	kEgtkqnZ7Od153ZDnHlsVXBpGkeich+zys0na8DtFSSPnGAQEYVmqxJzX3HaT6lV8KflwtYFnDR
	OdOF8Rk/obllC19GUBfUZfKXtoOSx063vgsGglcaezPoz+9wXcNYvpF3mz9+Z/pH7V9OSvjxQmy
	HPEGiTBoOdpr+HdMyAZwQscK46Zed/qxb13zqB7t2wDmBO69y8EiwzOeuwLsXPBO3zpuF95ihV8
	J37XTkQcR0Zazw07gEjz83WCe57UQ6z5efGaalH9qR5qKBIJH6MPni8bLAxiIMrzttgNhK9M7R8
	bn1JW8o4XEavaTNmy8m1OsbIVm60EZVIHI9HEI81u74ZmF/SWtJ+ELK+EPtci6q0Sxl5jZ5HTEI
	lbYQYq/vFmgAcf0kS2nCB6ApVyfelfX0MxkmF3X+7CLI0593KsTJzVA6UBOOPi1htXoLC+NI8xg
	FIbcs45ENzfzIOaxB0vc+C0xQJ+9HJVQqPVEXWAiHg5uEJ+n7x8YmXU93IAAaf2BQs6yBEepO5I
	MZTLVbVKt8QLwcJiCbj7/ZiEZvrktCzcUnrvT1X0h7LqaFg=
X-Received: by 2002:a05:6402:a0c7:b0:6ba:649a:62e0 with SMTP id 4fb4d7f45d1cf-6c16c6c50b4mr292489a12.28.1796934653085;
        Thu, 10 Dec 2026 12:30:53 -0800 (PST)
Received: from L9JK9NPFH9 ([2a09:bac6:37ad:1e5a::306:2])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5591sm155984a12.2.2026.12.10.12.30.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 12:30:51 -0800 (PST)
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
Subject: [PATCH net-next v4 07/13] libbpf: Add __tx_extra_headroom() macro
Date: Thu, 10 Dec 2026 20:30:10 +0000
Message-ID: <634b8c2dc142d585b868f8b96ec5aa803899ce10.1796916434.git.tianyi@cloudflare.com>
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

Add a __tx_extra_headroom() macro for the "tx_extra_headroom:<bytes>"
decl tag, so that a program at tcx egress can declare its headroom like
this:

	SEC("tcx/egress")
	__tx_extra_headroom(64)
	int prog(struct __sk_buff *skb)

The argument goes into the tag as written, so it must be a decimal
number. Name the macro in netdevices.rst.

Signed-off-by: Tianyi Gao <tianyi@cloudflare.com>
---
v4:
- New patch.
---
 Documentation/networking/netdevices.rst | 2 ++
 tools/lib/bpf/bpf_helpers.h             | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/Documentation/networking/netdevices.rst b/Documentation/networking/netdevices.rst
index c44e380b7e1b..2c886d5d4393 100644
--- a/Documentation/networking/netdevices.rst
+++ b/Documentation/networking/netdevices.rst
@@ -490,6 +490,8 @@ main function. The value is a decimal number of bytes:
   __attribute__((btf_decl_tag("tx_extra_headroom:64")))
   int prog(struct __sk_buff *skb)
 
+libbpf provides ``__tx_extra_headroom(64)`` for this tag.
+
 The tag of the attached program covers the whole tail call chain. Tags on
 tail call targets, freplace programs and programs at tcx ingress are
 ignored. Loading a program whose tag is above 512 or does not parse fails
diff --git a/tools/lib/bpf/bpf_helpers.h b/tools/lib/bpf/bpf_helpers.h
index 9d160b5b9c0e..c31a8837ac5e 100644
--- a/tools/lib/bpf/bpf_helpers.h
+++ b/tools/lib/bpf/bpf_helpers.h
@@ -217,6 +217,8 @@ enum libbpf_tristate {
 #define __arg_trusted __attribute((btf_decl_tag("arg:trusted")))
 #define __arg_untrusted __attribute((btf_decl_tag("arg:untrusted")))
 #define __arg_arena __attribute((btf_decl_tag("arg:arena")))
+#define __tx_extra_headroom(bytes) \
+	__attribute__((btf_decl_tag("tx_extra_headroom:" #bytes)))
 
 #ifndef ___bpf_concat
 #define ___bpf_concat(a, b) a ## b
-- 
2.56.0

