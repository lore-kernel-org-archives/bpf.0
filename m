Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797561638;
	b=iWOR2hueaZlxXV2y33de+JU5kA+u8zxrHP38rAc9V0iwYEstT073fxgS4QUsQCDjz8EU
	 ylPnm52gyaL810GHqSMlU0aLoLwEvc8eW2GYjHHGTB3twrrB3Hk6XK/ETCSn6Lz0L3GXu
	 jza6GaQs/bCcx1yHPEHeN2yI8gUzFfPgGxN5/puTzqEmlq7rO4y+wOQ6KyMbXNrdO2qn4
	 zbO061ciYk9Epl6mHD6wReIHIYdAtuYYrV6Y2n69ysSM9iOVsz9LG0EQHMK38jsAfuJlg
	 V42etnvzOgAxL+FeTcH6LLfHfwAu6mVpScckFAKk0P9RRl44AI/SiMMaZ1u8G0Z2LYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797561638;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=f8eFHUic9iencaceFGZQP+HqrRCm6rm2xZlMzOqRmXc=;
	b=oh3YLReAhQMFbEgT1l9lTMj2Y1WRX1sE9+AA/ZEpeP5xETfet9w/M+SHEBUIXI4VFnOZ
	 gQpoTLauQjPtaLEDV4s7/nfZk3NcesAB2BY4f3q0PeN4sKP7t7Mf1WU2oKXjrMw4b8T53
	 YDwfz0NrWig8DTrM49oGl71QggWX7RfO7qe2pyCpOJBDIxD0daN8xUkpQFHkHsHFNWnw5
	 ngy0KIpm3arJpLaNs12k6PbNKz8mqLdlK7OUzuaMPUB9cgy3n8xulZeN1LHY3VJ3JR6Mb
	 TQ85C7f8NZ8Iji/UYc910Z7vUlsXBVezIBK5MFQReEuo5bgUHly463ptT3JnO/1rKhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=LTcezGHU;
	arc=none smtp.remote-ip=111.22.67.137
Received: from cmccmta4.chinamobile.com (cmccmta4.chinamobile.com [111.22.67.137])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BCB8E606A31D;
	Fri, 18 Dec 2026 02:40:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCB8E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=LTcezGHU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=LTcezGHUQQt8gABMyCrhTOIxuOx2PmU0FsQMsgehEAHG4gSzcca6rX42PjojOZOVOMOGSnhCJoa+T
	 ADLt8ArWt3xUreujE/ejPmzGPpciBcdr+NM6jYzqyE8QiunOzEMWI2nJDvpcPfRnqdzw79/zCuVnur
	 g0aPjTeNuL7/FiOM=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app08-12008 (RichMail) with SMTP id 2ee86b249d0b325-c1cc8;
	Fri, 18 Dec 2026 10:40:12 +0800 (CST)
X-RM-TRANSID:2ee86b249d0b325-c1cc8
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from openEuler-24.03.03 (unknown[8.153.199.75])
	by rmsmtp-syy-appsvr03-12003 (RichMail) with SMTP id 2ee36b249cf823b-cb957;
	Fri, 18 Dec 2026 10:40:12 +0800 (CST)
X-RM-TRANSID:2ee36b249cf823b-cb957
From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
To: "Michael S . Tsirkin" <mst@redhat.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	David Laight <david.laight.linux@gmail.com>,
	Jiaming Fan <fan.jiaming@hotmail.com>,
	Yunjian Wang <wangyunjian@huawei.com>,
	Zhao Gongyi <zhaogongyi@bytedance.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	bpf@vger.kernel.org,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v3] vhost_net: make the XDP batch path drop bad TX packets like sendmsg()
Date: Thu, 17 Dec 2026 18:39:52 -0800
Message-ID: <20261218023952.23072-1-yanhaishuang@cmss.chinamobile.com>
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

Commit dc9c9e72ff3b ("vhost_net: avoid tx queue stuck when sendmsg
fails") made handle_tx_copy() drop a packet that tun rejects instead of
retrying it forever, but not on the XDP batch path used with unlimited
sndbuf. A packet that vhost_net_build_xdp() rejects with -EINVAL or
-EFAULT, e.g. one with a bad virtio-net header, is still retried forever
there and the TX queue stalls.

Drop it there too. -ENOMEM is still retried later and -ENOSPC still
takes the single packet path, as before.

Found by code review. Tested with a bad packet followed by a good one on
/dev/vhost-net: the queue stalled before, both packets complete after.

Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
---
v3:
- Target net-next and drop the Fixes tag (Paolo), refer to dc9c9e72ff3b
  in the changelog instead (Michael).
- Keep the -ENOMEM retry as before, so memory pressure no longer sends
  more packets through sendmsg() (Michael, Paolo).
- Drop unlikely() (David).
- Drop Jiaming's Reviewed-by, as the -ENOMEM handling changed.

v2: https://lore.kernel.org/netdev/20261209075838.54872-1-yanhaishuang@cmss.chinamobile.com/
v1: https://lore.kernel.org/netdev/20261206132636.17250-1-yanhaishuang@cmss.chinamobile.com/

The issue was found with the help of an AI coding assistant.

 drivers/vhost/net.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
index 2adfe3678f76..2701f6c325b0 100644
--- a/drivers/vhost/net.c
+++ b/drivers/vhost/net.c
@@ -820,11 +820,15 @@ static void handle_tx_copy(struct vhost_net *net, struct socket *sock)
 			err = vhost_net_build_xdp(nvq, &msg.msg_iter);
 			if (!err) {
 				goto done;
-			} else if (unlikely(err != -ENOSPC)) {
+			} else if (err == -ENOMEM) {
 				vhost_tx_batch(net, nvq, sock, &msg);
 				vhost_discard_vq_desc(vq, 1, ndesc);
 				vhost_net_enable_vq(net, vq);
 				break;
+			} else if (err != -ENOSPC) {
+				/* Bad packet: drop it, as sendmsg() would. */
+				pr_debug("Fail to build XDP buff: err %d\n", err);
+				goto done;
 			}
 
 			if (nvq->batched_xdp) {

base-commit: 69a014e502b42d2fcc3e5d2e2340b06bbf0f7ebc
-- 
2.43.0



