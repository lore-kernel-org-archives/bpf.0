Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462627;
	b=lj9CIRgXmCsVfHRs9wXb1CIRSDD/vSVanmbH5eu4MvQGied8XOQVACBSw8EKNR5gC6/Y
	 by003xsvXOfT6KSr4MatJfhoUxKUvLcfvXF7nyTN7YbMQcf71GARpuostyAYBRmRa0Nzi
	 CTmGQaU8xChEh5djSUCJvi6eciiibvxL1ywSsLp1DdTscrZrsDxj97ud9kThMiajr7YEQ
	 KF6J4YYZLVqLjPSzUXsxStQ5TneIeTOIOJ6umTYT+YRrzbe5XPpTSzmehEssnRzS2Ge/n
	 z+xqpmeZLzRDAabFUKlkvDSXS3L4A31PDfV2XRwqkHS64oP3TvYPuGcKxHJm0CukStA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462627;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=a7WPlQun1FtHLhCuSPJJ3yatSJscV2R9FUwW+U4aw5w=;
	b=B4hWOJ8Ua1MpdW+QoPaAfdDn9JoLbFMgmDJ06/mB1LBPIEMnQ64DoirXCl1Qejea+9A1
	 POk5oXSBgT3Mdlok2OrtBtb534tw/FeUBl0crN14MxBpL7vhELVu5uy2n6fvCcREmS4SP
	 XOu7evLUkOiRQahpTDnPkUobshbDgZRt2DfyJOk//abCxIvcSkawOomq4tMFgQR7LV1tK
	 0IalE2/vq+IX96ET11g5nyQBRCuqukI2m0D8c74Qotc6lztFOfE9ShlLNoPRh42Qti9Yj
	 Jahvq0Nod8H4r0yGv/HQLBWgVZ2e/0WX4cdRRJqXCKZ/8M+7BAsH8h6qzy0eDAEaQlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="V8XOA/Lk";
	arc=none smtp.remote-ip=91.218.175.225
Received: from out-225.mta0.migadu.com (out-225.mta0.migadu.com [91.218.175.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC44A606A31F
	for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 12:57:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC44A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=V8XOA/Lk
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=/WYI0IVcKUhCauBmaYMBz1ffXiXr9lygplj4hUfjdyU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798462624; v=1; x=1799067424;
 b=V8XOA/LkL/2LMVkE38QkOoS/9q97BHQR3P3DCz7y+hgiwNNCNEf8RpB6G9HOWFZ5oIpW3J6A
 B9s74bo67H8o6FZ7qaB0Y2X5FVoMd2sRMDVnPc8w08co88IgZF9Efb+gFdkKJLarBijlN6+wtWS
 qB/oV7Q0keohJA1SZoxGz8Ds=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 59b29eb885757084;
	Mon, 28 Dec 2026 12:57:04 +0000
X-Mizu-Trace-ID: 59b29eb885757084
X-Migadu-Flow: FLOW_OUT
From: Jiayuan Chen <jiayuan.chen@linux.dev>
To: bpf@vger.kernel.org
Cc: Jiayuan Chen <jiayuan.chen@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	netdev@vger.kernel.org
Subject: [PATCH bpf] bpf: devmap: fix wrong xdp_prog run on frames sharing a bulk queue
Date: Mon, 28 Dec 2026 20:56:49 +0800
Message-ID: <20261228125650.215117-1-jiayuan.chen@linux.dev>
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

Two devmap entries can point to the same netdev with different progs,
e.g. traffic of two tenants leaves through the same uplink and each
entry has a prog that pushes its own VLAN tag:

  map[0] = {eth1, progA}		<= push VLAN 100
  map[1] = {eth1, progB}		<= push VLAN 200

Frames redirected to map[0] should run progA and frames redirected to
map[1] should run progB. But frames redirected to map[0] can run progB,
and vice versa, so they leave with the wrong tag.

The bulk queue is per netdev, not per devmap entry, and bq->xdp_prog is
only set by the first frame queued after __dev_flush(). Frames queued
after that are added no matter which prog they came with:

	if (!bq->dev_rx) {		<= first frame after __dev_flush()
		bq->dev_rx = dev_rx;
		bq->xdp_prog = xdp_prog;	<= used for all queued frames
		list_add(&bq->flush_node, flush_list);
	}

	bq->q[bq->count++] = xdpf;

The same goes for an entry with a prog mixed with an entry without one,
or with bpf_redirect() to the same netdev.

Fix it by sending the queued frames out before switching to another
prog. Send them with XDP_XMIT_FLUSH, since the frames queued after the
switch may all be dropped by the new prog and then nothing flushes them.

The cost is that frames for different progs are no longer sent in one
bulk when they arrive interleaved. That is the price to pay for such a
setup.

Saving a prog per frame would work too, but it grows the per-cpu bulk
queue and needs more changes.

Fixes: cb261b594b41 ("bpf: Run devmap xdp_prog on flush instead of bulk enqueue")
Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
---
sashiko may point out a related case: 16 frames are queued, the 17th
frame makes bq_enqueue() send them with bq_xmit_all(bq, 0), and then the
prog returns XDP_DROP for the 17th frame. __dev_flush() has nothing left
to send, so the first 16 frames are not flushed until later traffic does
it.

This is not handled here. It also comes from the blamed commit, but
nobody has complained about it, so the use case looks limited. This
patch only fixes the case we hit in production.
---
 kernel/bpf/devmap.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/kernel/bpf/devmap.c b/kernel/bpf/devmap.c
index 2037d23364be..5bbc62b0f206 100644
--- a/kernel/bpf/devmap.c
+++ b/kernel/bpf/devmap.c
@@ -470,6 +470,12 @@ static void bq_enqueue(struct net_device *dev, struct xdp_frame *xdpf,
 	local_lock_nested_bh(&dev->xdp_bulkq->bq_lock);
 	bq = this_cpu_ptr(dev->xdp_bulkq);
 
+	if (bq->dev_rx && unlikely(bq->xdp_prog != xdp_prog)) {
+		/* Queued frames must run the prog they were enqueued with. */
+		bq_xmit_all(bq, XDP_XMIT_FLUSH);
+		bq->xdp_prog = xdp_prog;
+	}
+
 	if (unlikely(bq->count == DEV_MAP_BULK_SIZE))
 		bq_xmit_all(bq, 0);
 
-- 
2.43.0

