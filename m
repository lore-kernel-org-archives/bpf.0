Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798371548;
	b=o7r0P+Ic0guLZWmTZ0dBmh4zw/nUQpa6WJiE7/LBCHBSyGoyuMYrtNSxezCx5jPVjY4D
	 ZocmcC5sqfJd9JD2N4VQeZXnuaiWlF9wUYGEZA3LG0Ys50LKSyOuaspxvseB01SDRJwgy
	 0lVn0WpvQ6fdWiug/p1JDqahLkdHk+UEjGF3JpaG1LhVZBNGswx/ESVNv5dO2to8f+Nu8
	 nUksHJWi+fDC7Okatyh75AVauqu16mBEAVN8xuO8fuvrmSvLkolNB5I3MrsHCZCVZIn/c
	 gFtNKJMTLWOVoSBCPmZ+EDpntrgnZrScnPch+vTC54gb4x81N+ll9zPXsUiB7KGcxBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798371548;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=yl4A7XQlvtK+DoVFE95NukmSLNVKo05FvzEkl0ELML0=;
	b=Yp403i+YmpFdmraQokJr3ESP1p9g3LQtMx0YYMaUI6M5CthLjS3fvl8E7QDEPpdrLldU
	 JM6rtjgceaQVb+/poQkXV3ozFilpypOzAA33YoVcWU2ALsAwRlHrO7uM2NAK4+zH9K42h
	 UxNwhu77Vte+BNLj8VoYDpt+B9n0E6NQ2mZGBX4+RGh2YDmIzWegNhSBLdgQ6FOZMBVRw
	 qQ0AYHYBpJW8KoeW4W3iwcQ9hDJ05MVxvQJ3J0JdpwUP/8nT7ofGGXh9OtN21jDfRwfLy
	 4mkAiiXF5DSTFd5IlTr+4lwAuKesabFa5QXwNAmeSfWQiap+xRl1n1g6myceqhhpkSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="S7XK7u/l";
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9537F606A31F
	for <bpf@vger.kernel.org>; Sun, 27 Dec 2026 11:39:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9537F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S7XK7u/l
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e10f298b25so168891b3a.2
        for <bpf@vger.kernel.org>; Sun, 27 Dec 2026 03:39:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798371547; x=1798976347; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yl4A7XQlvtK+DoVFE95NukmSLNVKo05FvzEkl0ELML0=;
        b=S7XK7u/lr6sV09+ES17pjQ0tRolW1YxmoDwEdpgVJF5TRAyL+UhZ+RoCuPz81FiLfG
         xuWxuIFKzHkC4Sp3+edG8QXYa1SbI5q1Qn6h4iW5sPWgaLArBKNDmNgTFYffosMkx1za
         c+bdbrSfHwVwmJsZ+fUSCdtbksEbOrTlF+gUppaPGcQnWtQOnR7gn9SFRgtRX4uTcLQV
         SNx80mmRRcQ8tDQS2kF4EKbdAoTKwt4FGrTsS5moIYUq7YNGJDuX2gPVYLxpNxsXtfgz
         x8W5SoiVNd+3NdFmjVpQeZJkdsVXHaj/RDjrishQtYyjulfouNTu99AFr043RmqNiBgS
         Is1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798371547; x=1798976347;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yl4A7XQlvtK+DoVFE95NukmSLNVKo05FvzEkl0ELML0=;
        b=IhTdUb8owRhfDKGUEOe63iDEbuPqhjFut6P2RWOTbVoplRy2xnv4HWeTW1lx95VyzI
         MXxrtaK/saEC48356D77UA40EaOWH/64rvf1eZWq4kwpJDyz1vw33ZbVxYSuFRzbni2T
         fET16hDYBCNCXCurQgyiezymOPZvH/4akvvu+kL4MDqeBzYPS0+S5dzBIWj/IhsShHN3
         lilmLEnw3K2waT6sZyvqxAV/QmJQbeFiiv2g6/WrKLzpXtjKW+c3YbAqjg0u+0du8Z+Z
         rW3+La0C2cACJC++Ww+G95H19dSLfEEAWnJ3fPEpCfyFV+P5Bmi7Y/cQ9MEx6gZfDE2u
         OVQQ==
X-Gm-Message-State: AB4q+uEX1R1CK5d1EkNeWsP3RAkeXqPYgdaX20Rvz57UH9ROK4kseGpA
	JjscIHpMdmpOeMlUIx/iHZjcdkYObYIUcgxw7KJz3noPK4qaQKN0Kn5v
X-Gm-Gg: AZFdTZeMVy9f5nVusfDxjnocTLxhUMB9wMD6OkkbnE7MCXp7cuq0+A2GcGbeIX/yUvb
	XksD+sKKY4LskDOcjB5tBd0t0X6d2fWOx7vzhnn52nuciP0EMk8zpc/fnVOharT/+x1pFCzhXLL
	xb/DABl3F1OVb3qOijsTLAD8HYmxr3relYCMJkrQL2ow5u3kv3B395hmhXiXvRmbwpt2t5XPRBT
	mQPhjggphBj595jBoPAJBTdw9r7O/oa6x3M4BJeyluR3av7d6DJCpCvPrygU2maPHY5sRbgiB2k
	i6UjgxQtn7pzEGab3++ziO/EQKvb1sWR7ZdIfH5oSKe9Tw0OLO4p+bDEE7OYLbtTFpUirULxQu/
	wmIbJBv0YeoSoP6Uwts7C7UnjFsmKhr9+D8NzvWYDvb0QP9nW3AbQaoPjsnXmj39uUkEBpOKAo6
	da2vFToArV9WuIgkUaoDkhd0iWIDUwPrdUyAdJt5ufFJYS7a55NjaQ0gimDsn4jefdHOZSqDT8a
	2AW6s4JMIzpQtcjj+hl1oS7v4P8iXCZXJTFMRX2Zf1MXo96cWws1VxAxM2VnhLHOgFyJRhPA3mk
	rSlxmr9wHYHXOs6T6664LG55VvxnzjQG1HfFLk2aXvFwnQxCSzM+/HPJGbLizbKV09T8SoQ=
X-Received: by 2002:a05:6a00:3385:b0:8a0:4f14:8a4d with SMTP id d2e1a72fcca58-8f274db3dbfmr21369449b3a.2.1798371546923;
        Sun, 27 Dec 2026 03:39:06 -0800 (PST)
Received: from security.datascience.hku.hk ([175.159.181.20])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097e7bsm18100052b3a.4.2026.12.27.03.39.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 03:39:06 -0800 (PST)
From: Junzhe Yu <junzheyu1@gmail.com>
To: netdev@vger.kernel.org
Cc: bpf@vger.kernel.org,
	"David S. Miller" <davem@davemloft.net>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Eduard Zingerman <eddyz87@gmail.com>,
	John Fastabend <john.fastabend@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Eric Dumazet <edumazet@google.com>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Simon Horman <horms@kernel.org>,
	Song Liu <song@kernel.org>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Yonghong Song <yonghong.song@linux.dev>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [BUG] bpf: bpf_bind() from an IPv4 cgroup connect hook oopses in __inet6_bind() on the NULL ipv6_pinfo
Date: Sun, 27 Dec 2026 11:38:58 +0000
Message-ID: <20261227193857.311091553-1-junzheyu1@gmail.com>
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

Hello,

connect() on an AF_INET socket panics the kernel when a cgroup sock-addr
program attached for BPF_CGROUP_INET4_CONNECT calls bpf_bind() with an
AF_INET6 address.

bpf_bind() (net/core/filter.c) picks the bind implementation purely from
the address family in its program-controlled buffer:
addr->sa_family == AF_INET6 dispatches straight to __inet6_bind(), with
no check that sk itself is an IPv6 socket. sock_addr_func_proto() grants
the helper to both BPF_CGROUP_INET4_CONNECT and BPF_CGROUP_INET6_CONNECT
programs, so an IPv4 socket gets there easily.

__inet6_bind() does np = inet6_sk(sk), which is inet_sk(sk)->pinet6 --
NULL for every AF_INET socket, since pinet6 is only set in
inet6_create(). With an all-zero sin6_addr (in6addr_any, IPV6_ADDR_ANY)
both address-validation branches are skipped and the function reaches

  np->saddr = addr->sin6_addr;     /* net/ipv6/af_inet6.c:383 */

saddr is the first member of struct ipv6_pinfo, so this is a 16-byte
store at address 0.

The history: commit ad84b1eefe28 ("bpf: remove ipv6_bpf_stub completely
and use direct function calls") replaced the ipv6_bpf_stub indirection
with a direct __inet6_bind() call. The stub was .inet6_bind =
__inet6_bind, so the family mismatch oopsed the same way before that
commit; what the commit removed was the NULL-stub crash for the
ipv6-not-loaded case, together with a comment that overlooked the
INET4_CONNECT hook entirely ("cannot be NULL, since it's called from
bpf_cgroup_inet6_connect hook").

Reproducer
==========

Run as root (CAP_BPF + CAP_NET_ADMIN) inside a cgroup v2:

  1. load a BPF_PROG_TYPE_CGROUP_SOCK_ADDR program for
     BPF_CGROUP_INET4_CONNECT whose body is, in C terms:

       struct sockaddr_in6 sa6 = {};
       sa6.sin6_family = AF_INET6;
       bpf_bind(ctx, &sa6, sizeof(sa6));
       return 1;

     (raw instructions, no libbpf needed)
  2. attach it to a cgroup and put the shell into it;
  3. socket(AF_INET, SOCK_STREAM, 0) and connect() to 127.0.0.1:1.

Result on c44104f3642d (v7.4-rc3-803), KASAN inline + lockdep, oops=panic:
  Oops: general protection fault, probably for non-canonical address 0xdffffc0000000000: 0000 [#1] SMP KASAN NOPTI
  KASAN: null-ptr-deref in range [0x0000000000000000-0x0000000000000007]
  CPU: 0 UID: 0 PID: 234 Comm: repro Not tainted 7.4.0-rc3 #1 PREEMPT(lazy)
  RIP: 0010:__inet6_bind+0x9d8/0x1a50
  Call Trace:
   <TASK>
   bpf_bind+0xc7/0x1b0
   bpf_prog_0740b31a883f364c+0x4e/0x59
   __cgroup_bpf_run_filter_sock_addr+0x423/0x950
   tcp_v4_pre_connect+0xd4/0x140
   __inet_stream_connect+0x2fd/0xf90
   inet_stream_connect+0x52/0xa0
   __sys_connect+0xfc/0x130
   __x64_sys_connect+0x6d/0xb0
   do_syscall_64+0x10b/0x5f0
   entry_SYSCALL_64_after_hwframe+0x77/0x7f
   </TASK>
  Kernel panic - not syncing: Fatal exception

RIP is the KASAN shadow check in front of the np->saddr store; without
KASAN it is the store itself. Master a79543c10b20 (2026-12-24) still
dispatches on the address family alone, and its __inet6_bind() still
takes np = inet6_sk(sk) before any check of sk->sk_family.

Refusing the mismatched family in bpf_bind() fixes it. With the check,
the same program makes bpf_bind() return -EAFNOSUPPORT; the program
ignores it and the connect proceeds over the normal IPv4 path (it
reports the usual ECONNREFUSED), no oops.

I can send the reproducer (a single C file, raw bpf() calls) and the
full log if you want them.

Thanks,
Junzhe Yu
junzheyu1@gmail.com

---
 net/core/filter.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/core/filter.c b/net/core/filter.c
index 53c042b..15153e4 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -6300,6 +6300,12 @@ BPF_CALL_3(bpf_bind, struct bpf_sock_addr_kern *, ctx, struct sockaddr *, addr,
 	} else if (addr->sa_family == AF_INET6) {
 		if (addr_len < SIN6_LEN_RFC2133)
 			return err;
+		/* __inet6_bind() dereferences inet6_sk(sk), which is only
+		 * valid on an AF_INET6 socket; refuse instead of binding an
+		 * IPv6 address onto a socket of another family.
+		 */
+		if (sk->sk_family != AF_INET6)
+			return -EAFNOSUPPORT;
 		if (((struct sockaddr_in6 *)addr)->sin6_port == htons(0))
 			flags |= BIND_FORCE_ADDRESS_NO_PORT;
 
