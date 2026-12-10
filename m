Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796889180;
	b=MWxQM4cQCLEHii9kX36b+lsaQNhYg579O4cJxBN06uPu0IACz8GLCm7dYZbCZwbEajsj
	 Xg1mBVWNXpjgO7UOEGbr5zm11Ex3xigF8F0kSQACWL7qAy6CItjJo9EPybhAZMMzrPwFA
	 yC0Kj7P8viD6uAcAjacXdukNhG8ArcY1MR9q7ze9aAVJObINnO+T6ZfiyS+vka53oOoN0
	 edJg2yippQDOQYom2LkRWX6szadl8Uab20gx8hWFqK1lauS5AS/7SmV+BhernPuphqeMN
	 9EdEFK73RK/0amclU3cv7CKObJ6bit/ncQD8dpAPuYW8PxpSgDxZNXvA5uXt9yj3rIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889180;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=PJDmcTmCrBBAeCi9j/FzZau1iJ6Cpw391MqiiaiwwDg=;
	b=Ryu+I7aD6EMYT/xDyQjd5uL9xt99LBDPx0uGjT5hiD1aS9qGykwnATiIbal9Ri9Lh9I2
	 dfLhxh4HAVuGbmNY42EZdClypvqJ13ahTMkYxn24XpC4A7RCzZ9ppbW9qHerAunu7z8OA
	 gSHC4pN5aVf7WKh3MSg9sfR+1kF2g0jdjR0YVyJlolVxKlAPeh+6JV16ZCkdFL6iFXSzp
	 FdbntGQG42rC27AQAjqLVss7yhQFiQ/N8XgsvoNGIQu28qRpLpUVaOZRIGCangfvwiAj3
	 Va189/eEWHgjWEZpNt1uOvYgtbjBRpF5EYZdhwIF+H7oXGu0qm91YK7cIUbTs05LNnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Nq/bNLYj";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64994606A31A;
	Thu, 10 Dec 2026 07:53:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nq/bNLYj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 936FD1F0092B;
	Thu, 10 Dec 2026 07:52:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796889180;
	bh=PJDmcTmCrBBAeCi9j/FzZau1iJ6Cpw391MqiiaiwwDg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Nq/bNLYj9uMufEZ8lVjPUq+uBdQjydFzf2wWqEULme7Ef4kWriJtZNGO9kIiCA3TW
	 r7AV3xe3XpU9Rh7I94n/kDimf53XomUJtTPEGhpVKGw5XJ06T6QJnozsTd7rTrD23E
	 1X/4OxaZGJ/gUkLDDHc57/y+T0m69hZh2F4vhA7G4Ku4CRUtxIex8SKOSFP+gW4mSO
	 rz7EoLCNs8FdVYbR8wc5pz7uHoofxiVS9EU6JkyIDl0vDv4DsvcmBe7xRitWYlpQje
	 DexQbWikx9qJ+FLQEUXsJDeohPpu3852B49/R6GXPh1alRwTFAY7L1j2XH+m3TdPDX
	 YQhDwzMQ1UoKg==
From: =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>
To: Magnus Karlsson <magnus.karlsson@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org
Cc: =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Simon Horman <horms@kernel.org>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	intel-wired-lan@lists.osuosl.org,
	=?UTF-8?q?Cl=C3=A9ment=20Lecigne?= <clecigne@google.com>,
	Michal Swiatkowski <michal.swiatkowski@linux.intel.com>,
	Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
	Kurt Kanzenbach <kurt@linutronix.de>,
	Michal Kubiak <michal.kubiak@intel.com>,
	Dragos Tatulea <dtatulea@nvidia.com>,
	Jason Xing <kerneljasonxing@gmail.com>
Subject: [PATCH net v7 3/4] intel: Copy the exact length of XSk packets to skbs
Date: Thu, 10 Dec 2026 08:52:25 +0100
Message-ID: <20261210075229.2611142-4-bjorn@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210075229.2611142-1-bjorn@kernel.org>
References: <20261210075229.2611142-1-bjorn@kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i40e, igb, igc and ixgbe copy an XSk zero-copy packet that the XDP
program passes into a new skb, and round the length of the copy up to
a multiple of 8 bytes. The copy then reads up to 7 bytes past the end
of the data. When the data ends at the end of the last chunk of the
UMEM, the read hits the guard page after the UMEM mapping and faults.

On i40e the device can already fill a single-buffer chunk to its end.

Copy the exact length.

Found by an AI code review agent in review of this series. Reproduced
on igb in QEMU. An AF_XDP socket in zero copy with 4K chunks, a UMEM
headroom of 2816 bytes and only the last chunk of the UMEM in the FILL
ring gets a 1024 byte frame that ends at the end of the chunk. An XDP
program that adds 4 bytes of metadata and passes the packet then
gives, with KASAN:

  BUG: KASAN: vmalloc-out-of-bounds in igb_clean_rx_irq_zc+0x704/0x13e8
  Read of size 1032 at addr ffff800083488bfc by task ksoftirqd/3/37

With this patch the same test passes.

Fixes: 6dba29537c0f ("i40e: respect metadata on XSK Rx to skb")
Fixes: f322a620be69 ("ixgbe: respect metadata on XSK Rx to skb")
Fixes: f9e61d365baf ("igc: don't reserve excessive XDP_PACKET_HEADROOM on XSK Rx to skb")
Fixes: 2c6196013f84 ("igb: Add AF_XDP zero-copy Rx support")
Acked-by: Alexander Lobakin <aleksander.lobakin@intel.com>
Reviewed-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
Reviewed-by: Jason Xing <kerneljasonxing@gmail.com>
Signed-off-by: Björn Töpel <bjorn@kernel.org>
---
 drivers/net/ethernet/intel/i40e/i40e_xsk.c   | 3 +--
 drivers/net/ethernet/intel/igb/igb_xsk.c     | 3 +--
 drivers/net/ethernet/intel/igc/igc_main.c    | 3 +--
 drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c | 3 +--
 4 files changed, 4 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_xsk.c b/drivers/net/ethernet/intel/i40e/i40e_xsk.c
index 5f5f33b2a097..03dd949a16b5 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_xsk.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_xsk.c
@@ -308,8 +308,7 @@ static struct sk_buff *i40e_construct_skb_zc(struct i40e_ring *rx_ring,
 	if (unlikely(!skb))
 		goto out;
 
-	memcpy(__skb_put(skb, totalsize), xdp->data_meta,
-	       ALIGN(totalsize, sizeof(long)));
+	memcpy(__skb_put(skb, totalsize), xdp->data_meta, totalsize);
 
 	if (metasize) {
 		skb_metadata_set(skb, metasize);
diff --git a/drivers/net/ethernet/intel/igb/igb_xsk.c b/drivers/net/ethernet/intel/igb/igb_xsk.c
index ce4a7b58cad2..aa00c36fe63f 100644
--- a/drivers/net/ethernet/intel/igb/igb_xsk.c
+++ b/drivers/net/ethernet/intel/igb/igb_xsk.c
@@ -280,8 +280,7 @@ static struct sk_buff *igb_construct_skb_zc(struct igb_ring *rx_ring,
 	if (timestamp)
 		skb_hwtstamps(skb)->hwtstamp = timestamp;
 
-	memcpy(__skb_put(skb, totalsize), xdp->data_meta,
-	       ALIGN(totalsize, sizeof(long)));
+	memcpy(__skb_put(skb, totalsize), xdp->data_meta, totalsize);
 
 	if (metasize) {
 		skb_metadata_set(skb, metasize);
diff --git a/drivers/net/ethernet/intel/igc/igc_main.c b/drivers/net/ethernet/intel/igc/igc_main.c
index 1fb5f3cbe93c..a3b153bbb081 100644
--- a/drivers/net/ethernet/intel/igc/igc_main.c
+++ b/drivers/net/ethernet/intel/igc/igc_main.c
@@ -2749,8 +2749,7 @@ static struct sk_buff *igc_construct_skb_zc(struct igc_ring *ring,
 	if (unlikely(!skb))
 		return NULL;
 
-	memcpy(__skb_put(skb, totalsize), xdp->data_meta,
-	       ALIGN(totalsize, sizeof(long)));
+	memcpy(__skb_put(skb, totalsize), xdp->data_meta, totalsize);
 
 	if (metasize) {
 		skb_metadata_set(skb, metasize);
diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
index 89f96c463f02..0d56466956c1 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
@@ -224,8 +224,7 @@ static struct sk_buff *ixgbe_construct_skb_zc(struct ixgbe_ring *rx_ring,
 	if (unlikely(!skb))
 		return NULL;
 
-	memcpy(__skb_put(skb, totalsize), xdp->data_meta,
-	       ALIGN(totalsize, sizeof(long)));
+	memcpy(__skb_put(skb, totalsize), xdp->data_meta, totalsize);
 
 	if (metasize) {
 		skb_metadata_set(skb, metasize);
-- 
2.56.1

