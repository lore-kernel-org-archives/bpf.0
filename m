Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798000756;
	b=hGIKe04mhjol8OptqliKRfHvlgUf8p2BXu/GLvzkbrt9FPU4QSZsPkYf+ysSAzcQaG9P
	 BiTxh6qOOmITdObvVcw00DD9KLfpcDtjgy7pTxXT3fVh2ChcZsmn/P58U3a3LZM+v9Una
	 NOahFmw7494Stl6Z0gt/bcACFXHEG7A+/b0YD8UbtHPYlVtEinANOk9PVFMqSJ6DwcLWJ
	 mfiYbtXwhXKX/utYw2i4CRbPJEP64HWNJFQ/syLhUI4Wl6LC6L6wRTsov/dHtKxX72oXC
	 bjzo7D/cV2qShdWCW6NVWhF91rMvJn/MKB1wCNr0mhhgm4aFdJ0xscI6UFpMd2MG1sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798000756;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qjr76GsFirsEb07T9w/0qZNVyDw6pkcKDf/um6L4hTc=;
	b=UiAVRv375gdQgw6omEMbPy7ZThI8ljCl3MLGsF9m4tPTbvoPt+MVetK+1FZccXFp91wX
	 g3RBZV75MTkyMAV0eMBnRAzqQ/mh1AhvJM0Lg68uJhd014nDEqL2+xItzJd6iALGoCd2j
	 yCXD/lc82nUAdlID1GVnFx0HbtGwiD66bGk1TXXor47zmFd2cuTB40DvJI1g3xxq0DD9Z
	 JnjebICHvkII513a2JL4q2U8+gC7orx0ZT5HjL0fL0VCW55ax50PwkoCnKgIhC3riW3rB
	 aEcxi/vul81pxJaczgwLsag1o+ZDD06gqdgaZOJKO/IzMwdM2jbgdOiAum1eKUwv3YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ICxKPs59;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DBE7606A333
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 04:39:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ICxKPs59
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A7BF1F000E4
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 04:39:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798000756;
	bh=qjr76GsFirsEb07T9w/0qZNVyDw6pkcKDf/um6L4hTc=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=ICxKPs59FHBxEm+Hf8J+yQKb3UONJ04zNaAsDWnf9pbcorlL6HBqbcSYv8wrwb/0H
	 B6vUY7HB1hR2RH90aftXkeEjZx3JmDU9BBhvJ0HN6BJLz25biJNZaI7e+d6Zmi9SfK
	 yPVE2iBHX10tHqN3l3Tk2m2fu0SmYh3UWj9vykOEOemz6zxsIh0A93dOGp7UZ1VcvA
	 UC2G1tohnfsvYZPlbiLzy4Ca3sX6iYRVj/0DggBS2No2GVRYKhzddwUvfiDA/zXQ0e
	 mqUucp9RCK8a0vfdtOz+1aB6jprIkcgBjGe0O6dYIpU/UeKoXbMB+n3zwOG28VOCC8
	 aYLvZhcZ0mQiQ==
Received: by mail-vk1-f169.google.com with SMTP id 71dfb90a1353d-5f1ccf9eb00so468657e0c.2
        for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 20:39:16 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGNgNO1e8pLGOFaAVdZZ3EV9oYWIftnPdHME2yrgGfm1F3mAUJWOcrkIW0AfqwrO8ikOPM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyaa+IIJtGSPr6YFi5CmKU2oef9l9CPHFwo7v1w05yHS01IvJ/
	ttS5cdESgOFKoWoTK1U/veX2QVqKsUI8OGRBvw3iobFP5PZeXQlgZb1Jee5tNOjqDFEt2auVsRW
	LPNsfeLWp8Oewd5FLo/AbAG7ndJXc1as=
X-Received: by 2002:a05:6122:6603:b0:5f0:3a4c:dc1f with SMTP id
 71dfb90a1353d-5f1f4b9df86mr1653852e0c.17.1798000755356; Tue, 22 Dec 2026
 20:39:15 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-stmmac_xdp_tx_unmap_fix-v3-1-31bc456967ff@oss.qualcomm.com>
In-Reply-To: <20261215-stmmac_xdp_tx_unmap_fix-v3-1-31bc456967ff@oss.qualcomm.com>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Wed, 23 Dec 2026 12:39:04 +0800
X-Gmail-Original-Message-ID: <CAGb2v648qsuppFFTapSTN5hdx0g6BN8ZLGkzfoh6yoz+86Ebxw@mail.gmail.com>
X-Gm-Features: Aa3M54odIZ3ZS1lF-j0O69QEHSXkDQdq4VLdkKhKSagsdj_YVCJyujLF-FUkJzU
Message-ID: <CAGb2v648qsuppFFTapSTN5hdx0g6BN8ZLGkzfoh6yoz+86Ebxw@mail.gmail.com>
Subject: Re: [PATCH net v3] net: stmmac: bound XDP TX buffers to the
 descriptor length limits
To: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, John Fastabend <john.fastabend@gmail.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, Ong Boon Leong <boon.leong.ong@intel.com>, netdev@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 4:47=E2=80=AFPM Lorenzo Bianconi
<lorenzo.bianconi@oss.qualcomm.com> wrote:
>
> The XDP TX path programs each buffer into a single TX descriptor and
> stores its length in the buffer1 length field. The width of that field,
> and whether a second buffer is usable, depends on the descriptor type and
> DMA mode:
>
>  - GMAC4/XGMAC use a 14-bit B1L; the driver caps it at BUF_SIZE_16KiB.
>  - Legacy enhanced descriptors use 13 bits in chain mode, capped at
>    BUF_SIZE_8KiB. In ring mode a buffer larger than BUF_SIZE_4KiB is spli=
t
>    into buffer1/buffer2, but the XDP path never programs des3 (the buffer=
2
>    DMA address), so the DMA would read buffer2 from a stale or zero
>    address.
>  - Legacy normal descriptors only have 11 bits (TDES1_BUFFER1_SIZE_MASK),
>    and ring mode has the same buffer2 problem.
>
> stmmac_xdp_xmit_xdpf() does not enforce these limits, so lengths that are
> too large are silently truncated (chain mode, GMAC4/XGMAC) or
> misprogrammed (ring mode). An XDP_TX program can grow a frame with
> bpf_xdp_adjust_tail() up to the RX page size, which exceeds the
> normal-descriptor limit with 4K pages and every limit with 64K pages.
> A devmap egress program can grow the head of a redirected frame the same
> way, up to the source device's frame size, after the MTU check in
> xdp_ok_fwd_dev() has already run.
>
> Check the head and every fragment against the maximum buffer length for
> the current descriptor setup. If one does not fit, drop the frame and
> roll back the descriptors already programmed. For normal descriptors, cap
> the length at min(BUF_SIZE_2KiB, TDES1_BUFFER1_SIZE_MASK), so the limit
> stays within the field and the ring-mode buffer1 split threshold whether
> or not BUF_SIZE_2KiB is aligned to the bus width. On GMAC4/XGMAC, also

AFAIK the TX buffer size does not need to be aligned? So just use
TDES1_BUFFER1_SIZE_MASK. And please use FIELD_MAX(TDES1_BUFFER1_SIZE_MASK).

> reject frames whose total length does not fit in the 15-bit TDES3
> packet-size field, as a defensive check.
>
> This patch only fixes the XDP_TX and ndo_xdp_xmit paths handled by
> stmmac_xdp_xmit_xdpf() (page_pool backed XDP_TX and redirected
> xdp_frames). The AF_XDP zero-copy TX path, stmmac_xdp_xmit_zc(), is not
> covered and will be addressed separately.
>
> Fixes: be8b38a722e6 ("net: stmmac: Add support for XDP_TX action")
> Fixes: 8b278a5b69a2 ("net: stmmac: Add support for XDP_REDIRECT action")
> Fixes: 74c553648fb8 ("net: stmmac: add XDP multi-buff support for TX side=
")
> Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> ---
> Changes in v3:
> - Drop XSK fix for the moment.
> - Link to v2: https://lore.kernel.org/r/20261210-stmmac_xdp_tx_unmap_fix-=
v2-1-d0f3cd5d5ebe@oss.qualcomm.com
>
> Changes in v2:
> - Add missing TX max buffer length check in AF_XDP path.
> - Link to v1: https://lore.kernel.org/r/20261207-stmmac_xdp_tx_unmap_fix-=
v1-1-061724dd4624@oss.qualcomm.com
> ---
>  drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 36 +++++++++++++++++=
++++--
>  1 file changed, 33 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/=
net/ethernet/stmicro/stmmac/stmmac_main.c
> index 39a65e9753ab..150be5492e39 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> @@ -82,6 +82,9 @@ MODULE_PARM_DESC(phyaddr, "Physical device address");
>
>  #define STMMAC_TX_THRESH(x)    ((x)->dma_conf.dma_tx_size / 4)
>
> +/* Maximum frame length encoded in the TDES3 packet size field (GMAC4/XG=
MAC) */
> +#define STMMAC_TX_MAX_FRAME_LEN        GENMASK(14, 0)

Just use FIELD_MAX(TDES3_PACKET_SIZE_MASK). Adding a new generic (not
specific to a type of descriptor or hardware core) ends up being confusing
down the road.

> +
>  /* Limit to make sure XDP TX and slow path can coexist */
>  #define STMMAC_XSK_TX_BUDGET_MAX       256
>  #define STMMAC_TX_XSK_AVAIL            16
> @@ -5294,19 +5297,31 @@ static unsigned int stmmac_rx_buf2_len(struct stm=
mac_priv *priv,
>         return plen > len ? plen - len : 0;
>  }
>
> +static int stmmac_xdp_max_buf_len(struct stmmac_priv *priv)
> +{
> +       if (dwmac_is_xmac(priv->plat->core_type))
> +               return BUF_SIZE_16KiB;
> +
> +       if (!priv->plat->enh_desc)
> +               return min_t(int, BUF_SIZE_2KiB, TDES1_BUFFER1_SIZE_MASK)=
;

As mentioned above the TX path has no size alignment requirement. So
this can simply be "return FIELD_MAX(TDES1_BUFFER1_SIZE_MASK)"

> +
> +       return priv->descriptor_mode =3D=3D STMMAC_RING_MODE ? BUF_SIZE_4=
KiB
> +                                                        : BUF_SIZE_8KiB;

And this
          return priv->descriptor_mode =3D=3D STMMAC_RING_MODE ? BUF_SIZE_4=
KiB
                                                           :
FIELD_MAX(ETDES1_BUFFER1_SIZE_MASK);

Preferably with a comment saying the BUF_SIZE_4KiB limit comes from the
(broken) ring mode buffer split (which should just be removed).

> +}
> +
>  static int stmmac_xdp_xmit_xdpf(struct stmmac_priv *priv, int queue,
>                                 struct xdp_frame *xdpf, bool dma_map)
>  {
>         struct skb_shared_info *sinfo =3D xdp_get_shared_info_from_frame(=
xdpf);
>         struct stmmac_tx_queue *tx_q =3D &priv->dma_conf.tx_queue[queue];
>         bool csum =3D !priv->plat->tx_queues_cfg[queue].coe_unsupported;
> +       int i =3D 0, max_buf_len =3D stmmac_xdp_max_buf_len(priv);
>         unsigned int txq_thr =3D STMMAC_TX_THRESH(priv);
>         unsigned int first_entry =3D tx_q->cur_tx;
>         unsigned int entry =3D tx_q->cur_tx;
>         unsigned int num_frames =3D 1;
>         struct dma_desc *desc;
>         u32 tx_coal;
> -       int i =3D 0;
>
>         if (unlikely(xdp_frame_has_frags(xdpf)))
>                 num_frames +=3D sinfo->nr_frags;
> @@ -5321,6 +5336,18 @@ static int stmmac_xdp_xmit_xdpf(struct stmmac_priv=
 *priv, int queue,
>                 return STMMAC_XDP_CONSUMED;
>         }
>
> +       /* On GMAC4/XGMAC the total frame length is stored in the 15-bit
> +        * TDES3 packet-size field (TDES3_PACKET_SIZE_MASK/XGMAC_TDES3_FL=
).
> +        * This cannot overflow today: XDP_TX frames are linear and the f=
rags
> +        * of redirected frames are bounded by the MTU in xdp_ok_fwd_dev(=
),
> +        * so with the head capped by the per-buffer check below the tota=
l
> +        * always fits. Keep it as a defensive check in case larger
> +        * multi-buffer frames become possible.
> +        */
> +       if (dwmac_is_xmac(priv->plat->core_type) &&
> +           xdp_get_frame_len(xdpf) > STMMAC_TX_MAX_FRAME_LEN)
> +               return STMMAC_XDP_CONSUMED;
> +
>         /* Disable TX checksum offload for jumbo frames on cores where
>          * checksum insertion is broken for oversized frames, matching th=
e
>          * stmmac_fix_features() workaround used by the skb path.
> @@ -5336,6 +5363,9 @@ static int stmmac_xdp_xmit_xdpf(struct stmmac_priv =
*priv, int queue,
>                 enum stmmac_txbuf_type buf_type;
>                 dma_addr_t dma_addr;
>
> +               if (len > max_buf_len)
> +                       goto error_drop;
> +
>                 desc =3D stmmac_get_tx_desc(priv, tx_q, entry);
>                 if (dma_map) {
>                         if (frag)
> @@ -5347,7 +5377,7 @@ static int stmmac_xdp_xmit_xdpf(struct stmmac_priv =
*priv, int queue,
>                                                           xdpf->data, len=
,
>                                                           DMA_TO_DEVICE);
>                         if (dma_mapping_error(priv->device, dma_addr))
> -                               goto error_dma_unmap;
> +                               goto error_drop;
>
>                         buf_type =3D STMMAC_TXBUF_T_XDP_NDO;
>                 } else {
> @@ -5407,7 +5437,7 @@ static int stmmac_xdp_xmit_xdpf(struct stmmac_priv =
*priv, int queue,
>
>         return STMMAC_XDP_TX;
>
> -error_dma_unmap:
> +error_drop:
>         while (first_entry !=3D entry) {
>                 desc =3D stmmac_get_tx_desc(priv, tx_q, first_entry);
>                 stmmac_release_tx_desc(priv, desc, priv->descriptor_mode)=
;
>
> ---
> base-commit: 4f5fcf28ef40d1da0e6d7fd8334500a1d96b9165
> change-id: 20261207-stmmac_xdp_tx_unmap_fix-c7baf6390b15
>
> Best regards,
> --
> Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
>
>
