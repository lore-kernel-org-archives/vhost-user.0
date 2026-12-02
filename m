Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796237976;
	b=AfhKERG49RU+F4Rd6GdwTpYnJ8gCE+nEX7cwmSuvpxKEPLX6PWo0UjF2LtShmCmKL2pJ
	 OYmKmjB7USP39/vCiwzQJU/H2nbAoNmN6dk/ZrzxrO66H3/saP1qbEsEjLIUsgUmtQAu6
	 ue+R85AbFwIgJKU/hoVSbu2AG3kz5qviiXRTplslwuWcEmfo0NC2g5XVGPF/TDVlBS+nL
	 +VR6mleZBTQ0T9TcN2POrYicUILtHZ5DgMWFYMXnsKnNftmEsq4Trwmv78Zyg4P2o1DpH
	 pPNhvbePXt454ZS9/Alax0U0UcvP9cuR71qNo4koP88xYYV8/li9L8BPv9kdQpmRvgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796237976;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:In-Reply-To:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=Z+poU+OhE29i9SrhWz/iPS3qfhNmACjZqotdVBQxwP0=;
	b=rQppqsdZOmWddyDf3OxGFyAjo/2XxTJwenb5PVq2Fs8CH7O55NZzlFHtBMoyuL5w2q5q
	 0LoDJg0W1oNvOrxVVzaQsu+bmCFqv4vZYWiLeFLeEX5CdFz+FtL+FJcSlfx5j0s5HS6Uu
	 O/TUjCjkzMsFSgLi0O2FfPIVuTvbe9IYC3iS11yJVqsv1LWy7cYo3bPKZU9EZraZvvgI4
	 aX4ZQegbbf578/oL121avJZDXuzxj+iet8uAWJfoliQs2BSCDRcQ1M08Igkms8M6VxOVX
	 zBQKBaRBPZKKuCgO9D2MR/f3HnMrIffg7ua7tJ+vJYiLdvJ4uVw/SFqUN3cgUCqUa+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QqSaoscr;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B54D606A322
	for <vhost-user@lists.linux.dev>; Wed,  2 Dec 2026 18:59:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B54D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QqSaoscr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796237976;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Z+poU+OhE29i9SrhWz/iPS3qfhNmACjZqotdVBQxwP0=;
	b=QqSaoscrKnBTNCG6O+Lze1MNEMeaZnfI/ye7RUk4VHbHFmiulpWO3D6XtyAyvxfXO6Re4/
	YOw+BJlP3+PcJEvNL53Dln/eQousQL2Q2fH5Q4xPql77iUWY7Ns8rpoguYoIpaEdgyATUp
	MdxE0aOuDbjv20nC828CtFQ3ky950/M=
X-MC-Rep: binary re single
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-413-H4SK2guaNhWg2X9ofCQAEQ-1; Wed, 2 Dec 2026 18:59:33 +0000
X-MC-Unique: H4SK2guaNhWg2X9ofCQAEQ-1
X-Mimecast-MFC-AGG-ID: H4SK2guaNhWg2X9ofCQAEQ_1796237972
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4beee84c431so83583f8f.0
        for <vhost-user@lists.linux.dev>; Wed, 02 Dec 2026 10:59:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796237972; x=1796842772;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Z+poU+OhE29i9SrhWz/iPS3qfhNmACjZqotdVBQxwP0=;
        b=UgrGZV7Fvywm+8kg2l/SFiVNNBZzW3yGnegjQ6hlrD3dzAXFa6qJID2B/9nO6AFsvp
         0jVjIvEj4ki5GsaK4pN3IpOsmD7jj1vLzRbDg5ActLHKqoCniLqOCgC1sXz7DooyBjHA
         wKyfAVPsFbjcXAdqOxVbZsWE4E/dJU0Jdbgbbh6KylCiZ3yDqnQ80kzg2xloFupo9hRy
         oz1SG3CAhg+us5NmmLzMJIs2IFXLUOif3AVKQjVeIWif3bDajMO5HiMaFO7OWJ8uPqvF
         l/MrTXihwCJU33sfGU9Qqz1YNmxQJ3Kj9v1fDZ/chx6o5uhNb3M0Q6ezhoDPIjcj8031
         Tluw==
X-Forwarded-Encrypted: i=1; AL+hErGyYb2LERXFxf+AxtnGVIvDUF5jX/mVSJb5QkyClgbclNqv0y0tbZhd2uyiADb9It9hxEDPZpX9XBsf@lists.linux.dev
X-Gm-Message-State: APuU4Z/TFRYw9+2ivlF8nzz/GYFhsHt6UqH7v6k/JKDnWtKiVDDG8C0w
	VJAV1kKCvoooONiYULOvYAVFEEFFtO0i/Kr1IrhypSHjr/ehE+svZZMSsFf4vsW9EaIlgBwl3OG
	vrgbmIWIX4aJoafT1W1cFY4f+J23WSPG2fsi9CF82OE0UUYcXSbf9aSDexbYG3Ig=
X-Gm-Gg: AZFdTZfKSSoyUelZPWLDehEqjVIaZ3R7Gog3MEgaZFVRk/WaVQ2e02tdb/zpqhP9v62
	Oh8pU2NBnfhzMDgDhcG/KM+CuScTW0r1C6yYT6Gg66PLBRVwOocOjQGa42394lgFhGFC85TEnsV
	w1M1H3ImmDbzB8N2JvgLOgfpVl4ZBRFHkWWSZiSkj+lU5eydADGgEZ5ox6SgDJGVxs7ynjVKJPw
	CNxOeA+eIbJ6AMERO71CiRxDvhDwtq+l0pCONIJL0tCs1AEmz1+PxseyLS9qaceBu5mp6hf8lqT
	O44H9vTgxfKtmT7YLX1c4Ovlfe4a0Eq2UOMt8UOT8YhBL5XCxhFvR7DmcyLaCw6nrsbcAIO3cbr
	oeSrUPcl4kIlfrpAhDpBNW0B12jhqkHvAH4SadLUBGUruv3CJ6W3Plb46UlvgtrWxGrchP6pPtm
	s2x4Ts2hus3jkMsw==
X-Received: by 2002:a05:6000:250e:b0:48e:d7c:4bc3 with SMTP id ffacd0b85a97d-4aa5805e1e3mr93660711f8f.21.1796237971802;
        Wed, 02 Dec 2026 10:59:31 -0800 (PST)
X-Received: by 2002:a05:6000:250e:b0:48e:d7c:4bc3 with SMTP id ffacd0b85a97d-4aa5805e1e3mr93660666f8f.21.1796237971336;
        Wed, 02 Dec 2026 10:59:31 -0800 (PST)
Received: from sgarzare-redhat (ip190-139-192-82.pool-bba.aruba.it. [82.192.139.190])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf6804sm78965670f8f.10.2026.12.02.10.59.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:59:29 -0800 (PST)
Date: Wed, 2 Dec 2026 19:59:23 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Philippe =?utf-8?Q?Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Cc: Changyuan Lyu <changyuanl@google.com>, mst@redhat.com, 
	qemu-devel@nongnu.org, vhost-user@lists.linux.dev
Subject: Re: [PATCH v2] libvhost-user: honor the offset of
 VHOST_USER_GET_CONFIG
Message-ID: <axBqOXRPBvSgbwge@sgarzare-redhat>
References: <aw6rCnYaXneeFjaX@sgarzare-redhat>
 <20261201151024.544854-1-changyuanl@google.com>
 <aw_h2AFpqwAiuQZ8@sgarzare-redhat>
 <ca697fca-d278-473f-af49-73cb566773fa@oss.qualcomm.com>
X-Mailing-List: vhost-user@lists.linux.dev
List-Id: <vhost-user.lists.linux.dev>
List-Post: <mailto:vhost-user@lists.linux.dev>
List-Help: <mailto:vhost-user+help@lists.linux.dev>
List-Subscribe: <mailto:vhost-user+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:vhost-user+unsubscribe@lists.linux.dev>
List-Owner: <mailto:vhost-user+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <ca697fca-d278-473f-af49-73cb566773fa@oss.qualcomm.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 8HSmDkJb2WI4SOlvd6j-BCkz9-V18v6BS1fcSlSys2I_1796237972
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=iso-8859-1; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Wed, Dec 02, 2026 at 07:33:41PM +0100, Philippe Mathieu-Daudé wrote:
>On 2/12/26 10:16, Stefano Garzarella wrote:
>>On Tue, Dec 01, 2026 at 07:10:24AM -0800, Changyuan Lyu wrote:
>>>In the vhost-user specification, the payload of VHOST_USER_GET_CONFIG
>>>carries an offset into the config space of the virtio device, an access
>>>size in bytes, and a byte array of that size with the contents of the
>>>config space (see "Virtio device config space" in
>>>docs/interop/vhost-user.rst). So a front-end may read any part of the
>>>config space.
>>>
>>>vu_get_config() hands the payload buffer and the size of the request to
>>>the get_config() callback of the device, and ignores the offset. The
>>>callback takes no offset and fills in the config space from its start,
>>>so the reply always carries the first bytes of the config space,
>>>whatever offset the front-end asked for.
>>>
>>>QEMU does not notice, because it always reads the whole config space
>>>from offset 0. A front-end that forwards each config space access of
>>>the guest driver gets wrong data for every access at a non-zero offset.
>>>For example, with a vhost-user-blk export of qemu-storage-daemon, a
>>>Linux guest gets the low bytes of the capacity in place of num_queues
>>>and fails to probe the device:
>>>
>>> virtio_blk virtio0: MQ advertised but zero queues reported
>>> virtio_blk virtio0: probe with driver virtio_blk failed with error -22
>>>
>>>Ask the callback for the config space up to the end of the requested
>>>range, and move the range to the start of the reply. This keeps the
>>>callback as it is, so no device has to change. Reply with an error, a
>>>zero-length payload as the specification says, if the range does not
>>>fit in VHOST_USER_MAX_CONFIG_SIZE. The callbacks already reject a
>>>length beyond the end of their config space.
>>>
>>>Fixes: 0bc24d831e49 ("contrib/libvhost-user: enable virtio config 
>>>space messages")
>>>Signed-off-by: Changyuan Lyu <changyuanl@google.com>
>>>---
>>>Changes in v2:
>>>- Separate the get_config callback check from the offset/size 
>>>bounds check
>>> and unify the error path with goto err (Stefano).
>>>---
>>>subprojects/libvhost-user/libvhost-user.c | 33 ++++++++++++++++++-----
>>>subprojects/libvhost-user/libvhost-user.h |  2 +-
>>>2 files changed, 28 insertions(+), 7 deletions(-)
>>
>>Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>
>
>Is this a fix we want in the next 11.2 release?
>

IIUC it's broken since we started to support those messages (2018), so 
more than 8 years LOL. I guess it's not super urgent.

Thanks,
Stefano
