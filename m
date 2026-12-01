Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796123763;
	b=r52a5Ikr/u85aWI5cofyUwvQ9VO3mQqlDRHhzAEyXfDPJ9hiizKrsyYSJquZ8SBOA5xY
	 r5VeABPola1VDnn065OqSW4YKnzAjeS38RX3/pAXXDxa5zd2wv1fayes1laX1j9xSip10
	 p8CHzmpR8H+DKOrNRu+/96i+zGdRv+jm3bJt86I+vmnpbkWDUbfUYDA96qh0pC2RHyBWE
	 Lp8WLofQCxPiiwZZAyZXaNlATjxrV3B4GH5+z+OiRstfuEtPj2YLe19vVjnDqH/eaJZLK
	 ias3tfqPoCwsU1QhFNpOM6BSyR6MqE1sTn1S1iokh706Q4qABrCwLh84n91NPoRwp3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123763;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition;
	bh=mA8YpMc/jdjZJ5I0KkPdYthFRgOExUlS+um+Rm6nk2o=;
	b=3+If7fjpinx4H/Q/HkT8sjjp34PFVfDrw4BKzGGkfSYLH58O470vsA0d8SK5RcQtJn1m
	 Oa14usZyPzFBPsQJuMNWIu0M0+AgjmL0vh0ocGZ64yqAtnz0HxdV2MD4E5Av43KmKagsM
	 4iF3VBMOvZRJF2tfE+t9i2JGkEK8qtLdFNXuX+Gg9zzcBLrimMesSdBrekK1PCE90BXbe
	 rN7wfBkKUEQa6sHQDQhNWdxhTcC5h6lhFNOpVcXSV0DI2nnEqP5PvTNAV2oceQliSrXUf
	 m04n2VgZrX6npBwxjbB/3NLftqczleGtERZGJDV7HafJkp1L56LPkCaNG9RR7At9+Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZSktF8IQ;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B65CC606A32C
	for <vhost-user@lists.linux.dev>; Tue,  1 Dec 2026 11:16:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B65CC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZSktF8IQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796123761;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=mA8YpMc/jdjZJ5I0KkPdYthFRgOExUlS+um+Rm6nk2o=;
	b=ZSktF8IQ6jHEoodr/+10tOwcfTofc9a6t64AZsP3DXEy9pDzvcZzWIQ2xK6XvIwKYgwFNr
	EXFEltrdZ0JcGkrx4cyKkrvrgtWsC5cYgIqRV694KVq9plJKWgwl7Ee6O3veUfoW40H2a+
	Dw2nqBsfPAQyj4ubADVSL5xJlowQIa0=
X-MC-Rep: binary re single
Received: from mail-ed1-f72.google.com (mail-ed1-f72.google.com
 [209.85.208.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-139-k_JRmepYNiCg5jfS4P9Qow-1; Tue, 1 Dec 2026 11:15:59 +0000
X-MC-Unique: k_JRmepYNiCg5jfS4P9Qow-1
X-Mimecast-MFC-AGG-ID: k_JRmepYNiCg5jfS4P9Qow_1796123759
Received: by mail-ed1-f72.google.com with SMTP id 4fb4d7f45d1cf-6a5d57a8d51so5292181a12.1
        for <vhost-user@lists.linux.dev>; Tue, 01 Dec 2026 03:15:59 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796123758; x=1796728558;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mA8YpMc/jdjZJ5I0KkPdYthFRgOExUlS+um+Rm6nk2o=;
        b=Rs+w3JxRBo7Q40rYT2rhNj9IySRkO8UYK3VUuUe5O5cfWUiJ5yhlV/LOLpWPwX7n5A
         5JAas0Vjah6/8QHYUrK75E3dBy7n0FPJEyrniCgSKwOmup4lRoq8wWpv5jiYQuMJGg/S
         584GS8oZRZLqYM3d4of5CScMY3u7VjaQOo8vBAef/MdLGzZ0uWXU4+v3SdFgSTJJBJoR
         ciHfkGDzE47XqzEOUtRvJpysWo92PYQuOI4D8Zwp0iA8I+9xb0RbF/wewiPBDRTPkz8z
         gqTfEbKZ6wqBq1SthCt0RXr8gKynfWTWLla0/Z/Hml0w3DIUvLxhIOYgZ9UseUxwkidl
         Q+Yw==
X-Forwarded-Encrypted: i=1; AL+hErGkjDcW4Vkwcpl2j4trHwHL+C2plxIHnTCqEENCtaH3PAh+as8BLjcPIOh0cGSy3wkW9SfvaDwwnoKj@lists.linux.dev
X-Gm-Message-State: APuU4Z++x7UIoIOEO49p2H8xWvvXPpu67aMG0tpD5V9vC7wVCZroZvix
	EAFUfxWLv/nHkUTBLmvAwxW08OAHfUBA16s3aFs/kHvOEbTiFvslvNNnt4ZwFZw2nvftyfhfsph
	qXcwP0LA1qxaCUBud2a3n1IiqEBYLPi2uCDdMl8ZVuSn/yVxrz8pL6Dqv7Zk+9nbCJ4UED24=
X-Gm-Gg: AZFdTZeEdzxPpDRpbBU9kR2cFynaGmWYi9XxsDHtS8CSugzBHpsmcNBQGwzptdgZ9pw
	z+uP//QdUTaX1keq+8gCchjkluyvnpPQOQCxBHUdwAmnaQV2k715OdXwf5g90kGSMyWQSmHJL3u
	7ozdbojyomgssQc16HGKOm5tWHqH/wHVI7WMcEOvLyTYIU6/xoei8j4hqJKahULCEOwfy6fgsO1
	OVpaiepEcThKijbKZv1Csy6nJyPurwLQQGUjdBl2shs8o9e3ildlb248lRXCM6wSAu8Msj8w9a4
	iLGGoe8BT44SoBrBANrs9bKY/RKSHV0JOu6e2R55sMOPH1CH5AvijhpzMBGP4YPcgUVUa8cUpon
	hsZxW+fbOXWSwqqIrNdemnUeLVBBmUQP46pH/2fNLPqxdkfx1q6v1oI746S9SEaX3lVDnbFwAAE
	/zNpRydeiKd++7XA==
X-Received: by 2002:aa7:c1d9:0:b0:6b5:8c80:d12d with SMTP id 4fb4d7f45d1cf-6ba37e87eefmr19998778a12.37.1796123758500;
        Tue, 01 Dec 2026 03:15:58 -0800 (PST)
X-Received: by 2002:aa7:c1d9:0:b0:6b5:8c80:d12d with SMTP id 4fb4d7f45d1cf-6ba37e87eefmr19998742a12.37.1796123757939;
        Tue, 01 Dec 2026 03:15:57 -0800 (PST)
Received: from sgarzare-redhat (ip190-139-192-82.pool-bba.aruba.it. [82.192.139.190])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2d60sm71029679f8f.3.2026.12.01.03.15.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:15:57 -0800 (PST)
Date: Tue, 1 Dec 2026 12:15:52 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Changyuan Lyu <changyuanl@google.com>
Cc: qemu-devel@nongnu.org, "Michael S. Tsirkin" <mst@redhat.com>, 
	vhost-user@lists.linux.dev
Subject: Re: [PATCH] libvhost-user: honor the offset of VHOST_USER_GET_CONFIG
Message-ID: <aw6rCnYaXneeFjaX@sgarzare-redhat>
References: <20261121003556.2270798-1-changyuanl@google.com>
X-Mailing-List: vhost-user@lists.linux.dev
List-Id: <vhost-user.lists.linux.dev>
List-Post: <mailto:vhost-user@lists.linux.dev>
List-Help: <mailto:vhost-user+help@lists.linux.dev>
List-Subscribe: <mailto:vhost-user+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:vhost-user+unsubscribe@lists.linux.dev>
List-Owner: <mailto:vhost-user+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261121003556.2270798-1-changyuanl@google.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: sXOquxT-EeiitoP3CbNC4nPne0rNH2ft7Vjb03euRTc_1796123759
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Fri, Nov 20, 2026 at 04:35:56PM -0800, Changyuan Lyu wrote:
> In the vhost-user specification, the payload of VHOST_USER_GET_CONFIG
> carries an offset into the config space of the virtio device, an access
> size in bytes, and a byte array of that size with the contents of the
> config space (see "Virtio device config space" in
> docs/interop/vhost-user.rst). So a front-end may read any part of the
> config space.
> 
> vu_get_config() hands the payload buffer and the size of the request to
> the get_config() callback of the device, and ignores the offset. The
> callback takes no offset and fills in the config space from its start,
> so the reply always carries the first bytes of the config space,
> whatever offset the front-end asked for.
> 
> QEMU does not notice, because it always reads the whole config space
> from offset 0. A front-end that forwards each config space access of
> the guest driver gets wrong data for every access at a non-zero offset.
> For example, with a vhost-user-blk export of qemu-storage-daemon, a
> Linux guest gets the low bytes of the capacity in place of num_queues
> and fails to probe the device:
> 
>   virtio_blk virtio0: MQ advertised but zero queues reported
>   virtio_blk virtio0: probe with driver virtio_blk failed with error -22
> 
> Ask the callback for the config space up to the end of the requested
> range, and move the range to the start of the reply. This keeps the
> callback as it is, so no device has to change. Reply with an error, a
> zero-length payload as the specification says, if the range does not
> fit in VHOST_USER_MAX_CONFIG_SIZE. The callbacks already reject a
> length beyond the end of their config space.
> 
> Fixes: 0bc24d831e49 ("contrib/libvhost-user: enable virtio config space messages")
> Signed-off-by: Changyuan Lyu <changyuanl@google.com>
> ---
>  subprojects/libvhost-user/libvhost-user.c | 17 ++++++++++++++---
>  subprojects/libvhost-user/libvhost-user.h |  2 +-
>  2 files changed, 15 insertions(+), 4 deletions(-)
> 
> diff --git a/subprojects/libvhost-user/libvhost-user.c b/subprojects/libvhost-user/libvhost-user.c
> index 52817cc733..a55899919c 100644
> --- a/subprojects/libvhost-user/libvhost-user.c
> +++ b/subprojects/libvhost-user/libvhost-user.c
> @@ -1902,16 +1902,27 @@ vu_set_backend_req_fd(VuDev *dev, VhostUserMsg *vmsg)
>  static bool
>  vu_get_config(VuDev *dev, VhostUserMsg *vmsg)
>  {
> +    uint32_t offset = vmsg->payload.config.offset;
> +    uint32_t size = vmsg->payload.config.size;
> +    uint8_t *region = vmsg->payload.config.region;
>      int ret = -1;
>  
> -    if (dev->iface->get_config) {
> -        ret = dev->iface->get_config(dev, vmsg->payload.config.region,
> -                                     vmsg->payload.config.size);
> +    /*
> +     * The get_config() callback takes no offset and fills in the config
> +     * space from its start. So get everything up to the end of the
> +     * requested range, and move the range to the start of the reply.
> +     */
> +    if (dev->iface->get_config &&
> +        offset <= VHOST_USER_MAX_CONFIG_SIZE &&
> +        size <= VHOST_USER_MAX_CONFIG_SIZE - offset) {

I don't like to mix the check of the callback with the check of the 
offset, please add a preliminary check with a goto, or an early return.

> +        ret = dev->iface->get_config(dev, region, offset + size);
>      }
>  
>      if (ret) {
>          /* resize to zero to indicate an error to frontend */
>          vmsg->size = 0;

IMO is more readable to add an early return here (or a goto if you want 
to uniform the error path with the offset check)

Thanks,
Stefano

> +    } else if (offset > 0) {
> +        memmove(region, region + offset, size);
>      }
>  
>      return true;
> diff --git a/subprojects/libvhost-user/libvhost-user.h b/subprojects/libvhost-user/libvhost-user.h
> index a534d70771..163adad719 100644
> --- a/subprojects/libvhost-user/libvhost-user.h
> +++ b/subprojects/libvhost-user/libvhost-user.h
> @@ -290,7 +290,7 @@ typedef struct VuDevIface {
>       * on unmanaged exit/crash.
>       */
>      vu_queue_is_processed_in_order_cb queue_is_processed_in_order;
> -    /* get the config space of the device */
> +    /* get the first len bytes of the config space of the device */
>      vu_get_config_cb get_config;
>      /* set the config space of the device */
>      vu_set_config_cb set_config;
> -- 
> 2.56.1.750.gf70dc682cf-goog
> 
> 
