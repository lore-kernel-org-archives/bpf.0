Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798822579;
	b=ixUbA29TL2/yP7d5gGxkdU6c7/NCEBQRMUh2WM2EPp9gRILm9sKySFA3xYZhkriPQOfw
	 nca0K2dO36Z8xEo8/OQt/WvtRIEWAg5uAO9jm5TMaRlvVDyLEd/6K4Mmt3z8eJ3F2DukY
	 ZnPrsvOWffhv1E82WSaUm2KaCGUc4dzBVA7QkuYOzxPb/KYNSKZm5iHeDhjUJ53IJNJOK
	 HKNOTjqBjCpHvnq4K8R7R1HIMJDZdt4IsfHwM/A6/H2CiXREvvrN3YTtYvdE6b+szDAxe
	 kG8n+MM0ddP75bzBdT05gjRG9qvF9d3ROtvxmilylxjf+At5hwoKo/q2GjFyNfFO8tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798822579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=67MDMgbJEcWEX/2MPsgr0pfr9S6Cr37Br84StrrvqmE=;
	b=b3PyxftUIeQL2U56eStocG5Fr+CGhI4d1ljpoOOnWqcbDiop/u2/a0w+W01xwnrGiCfn
	 oEvpWcXhW9E9a4r6w2vttK5b271c4rwGp/R+B0dI3y751BvIYiQvGvX/thzk/5imncuNM
	 1n7pAZppTymwS+7bTQjeEz6wU+uQy1DD3YEQ3NVKt+j6TKZcckUEA8s6vuQAHwZcAwijW
	 915ua9uRStq+aDF2aAwaqMpqUNv2lcMP8aWay4kDVWSxavcCcPCpkVNYL5skisTHbOm+2
	 BusU1y/MiAYNtlZbasVDdMlF6TqRMb/R2J5/eGf5XicaUfp+td4pKyJTTBQHIcsN1eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MuuFoeQW;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A318606A31F
	for <bpf@vger.kernel.org>; Fri,  1 Jan 2027 16:56:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A318606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MuuFoeQW
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f7a7d28898so59921265ad.0
        for <bpf@vger.kernel.org>; Fri, 01 Jan 2027 08:56:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798822578; x=1799427378; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=67MDMgbJEcWEX/2MPsgr0pfr9S6Cr37Br84StrrvqmE=;
        b=MuuFoeQWcKqhpFVYofVmJpLBSsmyiLobRrIEQ1TW4jD1/Nsfxoow07PKv0J39o/Z11
         eME1zzM0Co+kByX/hKiyFyjel70yhfv/KdiU23RM66wVxMpjPg3kWPleJ2fOcz5cBkb4
         OtbpRlcfFYldS/tlzw7W1Mw0OZ51fZt7O9++p19S9ak5u7qzoMTvkfMSk9BavRrxcQnF
         bqQmN8+BqsLlqgoEKBuf26/He5oaEP5k2309nHEjPc+RrFf8ZyG8tABt4sO8yQ2hFGlQ
         hnkzxdr/UDAq+XBdotiRgpgXHEHpKBq+xYd6HsZct0w+FxBY3ZTmSSqZg/uPXSyiHZmq
         JuJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798822578; x=1799427378;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=67MDMgbJEcWEX/2MPsgr0pfr9S6Cr37Br84StrrvqmE=;
        b=DPPpOuk/rpd6UVDd195ev+prgy59IjIGYidpvJ5egzOczoz9PN+17qnyMC5AOopi0L
         4vKjnKnX7XzVCZGTLxK8vvoNopYl2gKzcvBOezAr3Ib/MAUv0+V1ZKrnw8NQSPUj2fTW
         Eg7VsI7f1GJhtMCoafzbKHKwQesf+FwbuxkwseP8WekoO4iuDQw/vSMAp8qt6SOSjptI
         wqLWHlK46EwYrzyhEUyuXUxNXqxtMx9dbMJLP1gCEqy5dcBHya/qkrf1geXO1kLf8B8N
         cYHATSxaCjjcBluM3jky9Yo7gaNI35hhjyPDPfL6CvIhg4YPN/b4J7xqvoD02KMmLAqd
         aBXg==
X-Gm-Message-State: AB4q+uFBh55N1vec3eIQ9nt2VOjSoOo8+x4+PULeju1NccwYoQazfCSM
	CH74hQE4yftcALEk8h35YMs/sxvt0YvL2458oOkK6Z7i6/R4MqJpnmBVx4mFLFRfCro=
X-Gm-Gg: AZFdTZfFHsQOBvx+ViA3SX2OfhtKy6aeG1a/WeM1vOycfxuC9XrrHtlr7giZUsof3gl
	45IRfwtIFu6zoLS8haMKIWPaDcPE3dyS7cVsR8QbKf3mnDo+/3v8fT6RnirKcoJu+Q4Ie4JR/SB
	EUe7DOkSRlk63okyfBbkBuwMDo3h8zQyO5kAUw9dNYbbIcx5l42+njsXdQVw8WDEr6MzT19z74l
	WhluTr7YKm+Cnwu3p4hk5ZRu5c9gOT1BONYbLrHd5BLL7nE2pp/GDYKOZBscdJES69MawR5Ny1M
	nsbPXrhkeV/bRg0dG8Ey60sYWqhErUvIsg6gqxGQMGRDKAdBYu5qPb/WhkFFak47ndH9kF4lPEP
	Pk2XKiHx+x9FNdxti9JY4KuKxw76pKrhgFgkrY9N8r9exz/81/XTmUM9A32M2oJwdXG70CUE4Rj
	CVuuAH7N8qW7nlzJo2pSoBHRpuoRYiXo20e5Tkxr6zrkqSc2VziybulbkfDyOMasBNjO9qnwrSg
	il/jkeAgAXHshE+Juf0tWoQnI/kzLY14Gf9RjHyT0I1DJW4FC6UXKU2ORKQutMU/IjkMsFfffd7
	BW5IHMGpiU7eQseShf8gqOZJFUbZludu1X2nOjWQo2lwbCaU1AFftN0rFfSk
X-Received: by 2002:a17:902:d4c3:b0:2f1:95c8:a723 with SMTP id d9443c01a7336-2f7721482b2mr288231675ad.38.1798822577781;
        Fri, 01 Jan 2027 08:56:17 -0800 (PST)
Received: from ubuntu-a.localdomain ([39.118.158.168])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f840ffc8aasm90405155ad.58.2027.01.01.08.56.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 08:56:17 -0800 (PST)
From: Kiwon Lee <kwl3434@gmail.com>
To: bpf@vger.kernel.org,
	netdev@vger.kernel.org
Cc: john.fastabend@gmail.com,
	jakub@cloudflare.com,
	jiayuan.chen@linux.dev,
	ast@kernel.org,
	daniel@iogearbox.net,
	edumazet@kernel.org,
	ncardwell@google.com,
	kuniyu@google.com,
	davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	Kiwon Lee <kwl3434@gmail.com>
Subject: [PATCH bpf] bpf, sockmap: detach psock->cork before tcp_bpf_push()
Date: Sat,  2 Jan 2027 01:56:00 +0900
Message-ID: <20270101165600.320772-1-kwl3434@gmail.com>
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

In tcp_bpf_send_verdict(), the __SK_REDIRECT branch detaches psock->cork
before dropping the socket lock, and later either restores any remaining
bytes to psock->cork or frees the detached cork, as done in
commit 815cfc482e63 ("bpf, sockmap: Check that the redirected message is
the cork") and commit 13c41b87e4a7 ("bpf, sockmap: Keep the rest of the
cork after a redirect").

However, the __SK_PASS branch calls tcp_bpf_push() while leaving
psock->cork attached.  Because tcp_bpf_push() calls tcp_sendmsg_locked(),
which can sleep in sk_stream_wait_memory() and temporarily release and
reacquire the socket lock, another thread calling sendmsg() on the same
socket can grab the same psock->cork concurrently:

  Thread 1 (__SK_PASS)               Thread 2 (concurrent sendmsg)
  ------------------------------     ----------------------------------
  msg = psock->cork
  tcp_bpf_push(sk, msg, ...)
    tcp_sendmsg_locked()
      sk_stream_wait_memory()
        release_sock(sk)             lock_sock(sk)
                                     msg_tx = psock->cork
                                     __SK_REDIRECT:
                                       psock->cork = NULL
                                       tcp_bpf_sendmsg_redir(..., msg)
                                       sk_msg_free(sk, msg)
                                       kfree(msg)
                                     release_sock(sk)
        lock_sock(sk)
    reads/updates freed msg -> slab-use-after-free / page Oops

Fix this by detaching psock->cork in the __SK_PASS branch when
psock->cork == msg before calling tcp_bpf_push(), matching __SK_REDIRECT.
On error, free the detached cork after sk_msg_free().  On success,
reattach it to psock->cork if unsent bytes remain and no other thread
installed a new cork; otherwise free any remaining data and kfree(msg).

Discovery and runtime verification:
This issue was found via LLM-assisted code audit followed by manual
locking and object-lifetime inspection of net/ipv4/tcp_bpf.c.  It was
reproduced and verified at runtime in a local QEMU VM running mainline
(7.4.0+) with CONFIG_BPF_SYSCALL=y, CONFIG_NET_SOCK_MSG=y, and
CONFIG_KASAN=y, using a BPF_PROG_TYPE_SK_MSG sockmap program
(SK_PASS -> SK_PASS -> SK_REDIRECT) and two threads calling sendmsg() on
the same corked TCP socket.  Because the natural sk_stream_wait_memory()
race window is narrow, a temporary release_sock() / msleep(100) /
lock_sock() delay was inserted before tcp_sendmsg_locked() in
tcp_bpf_push() during testing to widen that existing lock-free window
(and removed afterward).

Observed on the unpatched kernel (preceded by a WARN in
skb_splice_from_iter and followed by a page-fault Oops in __sk_msg_free):

  BUG: KASAN: slab-use-after-free in tcp_bpf_push+0x90b/0xb20
  Read of size 4 at addr ffff888004f9400c by task tcp_bpf_repro/64
  Call Trace:
   tcp_bpf_push+0x90b/0xb20
   tcp_bpf_sendmsg+0x83c/0x1e90
   __sys_sendto+0x34d/0x3e0
  Allocated by task 62:
   __kmalloc_cache_noprof+0x249/0x5e0
   tcp_bpf_sendmsg+0x1709/0x1e90
  Freed by task 65:
   kfree+0x30c/0x540
   tcp_bpf_sendmsg+0xe34/0x1e90
  The buggy address belongs to the object at ffff888004f94000
   which belongs to the cache kmalloc-1k of size 1024
  The buggy address is located 12 bytes inside of
   freed 1024-byte region [ffff888004f94000, ffff888004f94400)

On the patched kernel, both the same widened-window test and the
uninstrumented run completed cleanly with zero KASAN reports, warnings,
or Oopses.

Fixes: 604326b41a6f ("bpf, sockmap: convert to generic sk_msg interface")
Signed-off-by: Kiwon Lee <kwl3434@gmail.com>
---
 net/ipv4/tcp_bpf.c |   25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/net/ipv4/tcp_bpf.c b/net/ipv4/tcp_bpf.c
index 788ce08eef..c9a63ae279 100644
--- a/net/ipv4/tcp_bpf.c
+++ b/net/ipv4/tcp_bpf.c
@@ -488,6 +488,14 @@ static int tcp_bpf_send_verdict(struct sock *sk, struct sk_psock *psock,
 		/* The push may sleep without the socket lock, and it may fail */
 		if (!psock->apply_bytes)
 			psock->eval = __SK_NONE;
+		/*
+		 * Another thread can access or free psock->cork while
+		 * tcp_bpf_push() sleeps without the socket lock.
+		 */
+		if (psock->cork == msg) {
+			cork = true;
+			psock->cork = NULL;
+		}
 		origsize = msg->sg.size;
 		ret = tcp_bpf_push(sk, msg, tosend, flags, true);
 		if (unlikely(ret)) {
@@ -502,9 +510,26 @@ static int tcp_bpf_send_verdict(struct sock *sk, struct sk_psock *psock,
 				}
 			}
 			*copied -= sk_msg_free(sk, msg);
+			if (cork) {
+				kfree(msg);
+				msg = NULL;
+			}
 			break;
 		}
 		sk_msg_apply_bytes(psock, tosend);
+		/*
+		 * The verdict was for tosend bytes. The rest goes back, unless
+		 * another thread made a new cork while the lock was released.
+		 */
+		if (cork && msg->sg.size && !psock->cork) {
+			psock->cork = msg;
+			cork = false;
+		}
+		if (cork) {
+			sk_msg_free(sk, msg);
+			kfree(msg);
+			msg = NULL;
+		}
 		break;
 	case __SK_REDIRECT:
 		redir_ingress = psock->redir_ingress;
-- 
2.43.0
